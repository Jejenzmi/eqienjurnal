{**
 * templates/frontend/objects/article_summary.tpl
 *
 * Copyright (c) 2014-2019 Simon Fraser University
 * Copyright (c) 2003-2019 John Willinsky
 * Distributed under the GNU GPL v2. For full terms see the file docs/COPYING.
 *
 * @brief View of an Article summary which is shown within a list of articles.
 *
 * @uses $article Article The article
 * @uses $hasAccess bool Can this user access galleys for this context? The
 *       context may be an issue or an article
 * @uses $showDatePublished bool Show the date this article was published?
 * @uses $hideGalleys bool Hide the article galleys for this article?
 * @uses $primaryGenreIds array List of file genre ids for primary file types
 *}
{assign var=articlePath value=$article->getBestArticleId()}

{if !$doi }
    {assign var=doi  value=$article->_data['publications'][0]->_data['pub-id::doi']}
{/if}


{if (!$section.hideAuthor && $article->getHideAuthor() == $smarty.const.AUTHOR_TOC_DEFAULT) || $article->getHideAuthor() == $smarty.const.AUTHOR_TOC_SHOW}
    {assign var="showAuthor" value=true}
{/if}

{assign var=publication value=$article->getCurrentPublication()}
<div class="obj_article_summary">
    {if $publication->getLocalizedData('coverImage')}
        <div class="cover">
            <a {if $journal}href="{url journal=$journal->getPath() page="article" op="view" path=$articlePath}" {else}href="
                    {url page="article" op="view" path=$articlePath}" {/if} class="file">
                {assign var="coverImage" value=$article->getCurrentPublication()->getLocalizedData('coverImage')}
                <img src="{$article->getCurrentPublication()->getLocalizedCoverImageUrl($article->getData('contextId'))|escape}"
                    alt="{$coverImage.altText|escape|default:''}">
            </a>
        </div>
    {/if}

	<{$heading} class="title">
		<a id="article-{$article->getId()}" {if $journal}href="{url journal=$journal->getPath() page="article" op="view" path=$articlePath}"{else}href="{url page="article" op="view" path=$articlePath}"{/if}>
			{$article->getLocalizedTitle()|strip_unsafe_html}
			{if $article->getLocalizedSubtitle()}
				<span class="subtitle">
					{$article->getLocalizedSubtitle()|escape}
				</span>
			{/if}
		</a>
	</{$heading}>

    {if $showAuthor || $article->getPages() || ($article->getDatePublished() && $showDatePublished)}
        <div class="pengarang">
            {if $showAuthor}
                <div class="penulis">
                    <i class="fa fa-users green" aria-hidden="true"></i> {$article->getAuthorString()|escape}
                </div>
            {/if}

            {* Page numbers for this article *}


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
                        </div> 
                    {/if}

                    {if $galleys}
                        <div class="download_count">
                            {foreach from=$galleys item=galley name=galleyList}
                                <span> | <i class="fa fa-download" aria-hidden="true"></i> {$galley->getGalleyLabel()}
                                    views:</span>
                                <span><strong>{$galley->getViews()}</strong></span>
                            {/foreach}
                        </div>
                    {/if}
    </div>
    

    
        <div class="badge_doi">
            <div class="link_doi">
                {foreach from=$pubIdPlugins item=pubIdPlugin}
                    {if $issue->getPublished()}
                        {assign var=pubId value=$article->getStoredPubId($pubIdPlugin->getPubIdType())}
                    {else}
                        {assign var=pubId value=$pubIdPlugin->getPubId($article)}{* Preview pubId *}
                    {/if}
                    {if $pubId}
                        {assign var="doiUrl" value=$pubIdPlugin->getResolvingURL($currentJournal->getId(), $pubId)|escape}
                    {/if}
                {/foreach}

                {if $doi}

                    <i class="ai ai-doi" style="color: orange;">
                    </i><a href="https://doi.org/{$doi}" class="doi_link"> DOI : {$doi} </a>
                {/if}    
            </div>
                    {if $activeTheme->getOption('tampilbadge')}
                        <div class="dimension_badge">
                            <span class="__dimensions_badge_embed__" data-doi="{$doi}" data-style="large_rectangle"></span>
                            <script async src="https://badge.dimensions.ai/badge.js" charset="utf-8"></script>
                        </div>
                    {/if}
                
        </div>
        {if !$hideGalleys}
            <div class="tombol_galley">
                <div class="galleylist">
                    <ul class="galley_links">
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
                {if $article->getPages()}
                    <div class="halaman">
                        <i class="fa fa-file-text-o" aria-hidden="true"></i>{$article->getPages()|escape}
                    </div>
                {/if}

                {if $showDatePublished && $article->getDatePublished()}
                    <div class="published">
                        {$article->getDatePublished()|date_format:$dateFormatShort}
                    </div>
                {/if}
            </div>
        {/if}
        
    {call_hook name="Templates::Issue::Issue::Article"}
</div>