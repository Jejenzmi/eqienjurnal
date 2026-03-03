{**
 * templates/frontend/objects/article_summary.tpl
 *
 * Copyright (c) 2014-2021 Simon Fraser University
 * Copyright (c) 2003-2021 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @brief View of an Article summary which is shown within a list of articles.
 *
 * @uses $article Article The article
 * @uses $authorUserGroups Traversible The set of author user groups
 * @uses $hasAccess bool Can this user access galleys for this context? The
 *       context may be an issue or an article
 * @uses $showDatePublished bool Show the date this article was published?
 * @uses $hideGalleys bool Hide the article galleys for this article?
 * @uses $primaryGenreIds array List of file genre ids for primary file types
 * @uses $heading string HTML heading element, default: h2
 *}
{assign var=publication value=$article->getCurrentPublication()}
{assign var=articlePath value=$article->getBestArticleId()}

{if !$doi }
	{assign var=doi value=$article->getCurrentPublication()->getData('doiObject')}
{/if}
{assign var=articlePath value=$publication->getData('urlPath')|default:$article->getId()}
{if !$heading}
	{assign var="heading" value="h2"}
{/if}

{if (!$section.hideAuthor && $publication->getData('hideAuthor') == \APP\submission\Submission::AUTHOR_TOC_DEFAULT) || $publication->getData('hideAuthor') == \APP\submission\Submission::AUTHOR_TOC_SHOW}
	{assign var="showAuthor" value=true}
{/if}

<div class="obj_article_summary">
	{if $publication->getLocalizedData('coverImage')}
		<div class="cover">
			<a {if $journal}href="{url journal=$journal->getPath() page="article" op="view" path=$articlePath}"{else}href="{url page="article" op="view" path=$articlePath}"{/if} class="file">
				{assign var="coverImage" value=$publication->getLocalizedData('coverImage')}
				<img
					src="{$publication->getLocalizedCoverImageUrl($article->getData('contextId'))|escape}"
					alt="{$coverImage.altText|escape|default:''}"
				>
			</a>
		</div>
	{/if}

	<{$heading} class="title">
		<a id="article-{$article->getId()}" {if $journal}href="{url journal=$journal->getPath() page="article" op="view" path=$articlePath}"{else}href="{url page="article" op="view" path=$articlePath}"{/if}>
			{$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
			{assign var=localizedSubtitle value=$publication->getLocalizedSubtitle(null, 'html')|strip_unsafe_html}
			{if $localizedSubtitle}
				<span class="subtitle">{$localizedSubtitle}</span>
			{/if}
		</a>
	</{$heading}>

	{assign var=submissionPages value=$publication->getData('pages')}
	{assign var=submissionDatePublished value=$publication->getData('datePublished')}
	{if $showAuthor || $submissionPages || ($submissionDatePublished && $showDatePublished)}
	<div class="pengarang">
		{if $showAuthor}
		<div class="penulis">
			<i class="fa fa-users green" aria-hidden="true"></i> {$publication->getAuthorString($authorUserGroups)|escape}
		</div>
		{/if}

		{* Page numbers for this article *}
		{if $submissionPages}
			<div class="halaman">
			<i class="fa fa-file-text-o" aria-hidden="true"></i>{$submissionPages|escape}
			</div>
		{/if}

		{if $showDatePublished && $submissionDatePublished}
			<div class="published">
				{$submissionDatePublished|date_format:$dateFormatShort}
			</div>
		{/if}

	</div>
	{/if}

    <div class="toc_counts">
        {if is_a($article, 'PublishedArticle')}{assign var=galleys value=$article->getGalleys()}
        {/if}
            {$totalViews}
            <div class="abstract_count">
                <i class="fa fa-bar-chart" aria-hidden="true"></i>
                {translate key="article.abstract"} :
                <strong>{$article->getViews()}</strong>
            </div>
            {if $article->getGalleys()}
            <div class="download_count">
                {foreach from=$article->getGalleys() item=galley}
                    <span> <span class="galley_stat"><i class="fa fa-download"
                                aria-hidden="true"></i>{$galley->getGalleyLabel()}
                            :</span><strong>
                            {$galley->getViews()}</strong> </span>
                {/foreach}
                {/if}
                {if $galleys}
                {foreach from=$galleys item=galley name=galleyList}
                    <span> | <i class="fa fa-download" aria-hidden="true"></i> {$galley->getGalleyLabel()}
                        views:</span>
                    <span><strong>{$galley->getViews()}</strong></span>
                {/foreach}
            {/if}
            </div>
    </div>
        <div class="badge_doi">
            <div class="link_doi">
                {assign var=doiObject value=$article->getCurrentPublication()->getData('doiObject')}
                {if $doiObject}
                    {assign var="doiUrl" value=$doiObject->getData('doi')|escape}
                        {capture assign=translatedDOI}{translate key="doi.readerDisplayName"}{/capture}
                        <i class="ai ai-doi" style="color: orange;"></i>
                        {translate key="semicolon" label=$translatedDOI}
                        <a href="{url page="article" op="view" path=$articlePath}" class="doi_link">
                            {$doiUrl}
                        </a>
                {/if}
            </div>
            {if $activeTheme->getOption('tampilbadge')}
                <div class="dimension_badge">
                    <span class="__dimensions_badge_embed__" data-doi="{$doiUrl}" data-style="large_rectangle"></span>
                    <script async src="https://badge.dimensions.ai/badge.js" charset="utf-8"></script>
                </div>
            {/if}
        </div>
            {if !$hideGalleys}
                <div class="tombolgalley">
                    <ul class="galleys_links">
                        {foreach from=$article->getGalleys() item=galley}
                            {if $primaryGenreIds}
                                {assign var="file" value=$galley->getFile()}
                                {if !$galley->getRemoteUrl() && !($file && in_array($file->getGenreId(), $primaryGenreIds))}
                                    {continue}
                                {/if}
                            {/if}
                            <li>
                                {assign var="hasArticleAccess" value=$hasAccess}
                                {if $currentContext->getSetting('publishingMode') == $smarty.const.PUBLISHING_MODE_OPEN || $publication->getData('accessStatus') == $smarty.const.ARTICLE_ACCESS_OPEN}
                                    {assign var="hasArticleAccess" value=1}
                                {/if}
                                {include file="frontend/objects/galley_link.tpl" parent=$article labelledBy="article-{$article->getId()}"
                                hasAccess=$hasArticleAccess purchaseFee=$currentJournal->getData('purchaseArticleFee')
                                purchaseCurrency=$currentJournal->getData('currency')}
                            </li>
                        {/foreach}
                    </ul>
                </div>
            {/if}
	{call_hook name="Templates::Issue::Issue::Article"}
</div>
