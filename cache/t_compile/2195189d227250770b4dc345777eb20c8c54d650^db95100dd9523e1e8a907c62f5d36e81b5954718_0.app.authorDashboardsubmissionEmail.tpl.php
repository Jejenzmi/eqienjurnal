<?php
/* Smarty version 4.3.1, created on 2025-12-10 04:12:07
  from 'app:authorDashboardsubmissionEmail.tpl' */

/* @var Smarty_Internal_Template $_smarty_tpl */
if ($_smarty_tpl->_decodeProperties($_smarty_tpl, array (
  'version' => '4.3.1',
  'unifunc' => 'content_6938f317c64f57_49083770',
  'has_nocache_code' => false,
  'file_dependency' => 
  array (
    'db95100dd9523e1e8a907c62f5d36e81b5954718' => 
    array (
      0 => 'app:authorDashboardsubmissionEmail.tpl',
      1 => 1732910728,
      2 => 'app',
    ),
  ),
  'includes' => 
  array (
  ),
),false)) {
function content_6938f317c64f57_49083770 (Smarty_Internal_Template $_smarty_tpl) {
$_smarty_tpl->_checkPlugins(array(0=>array('file'=>'/home/stiemtc/public_html/ojs/lib/pkp/lib/vendor/smarty/smarty/libs/plugins/modifier.date_format.php','function'=>'smarty_modifier_date_format',),));
?>
<div class="pkp_submission_email">
	<h2>
		<?php echo call_user_func_array($_smarty_tpl->registered_plugins[ 'modifier' ][ 'escape' ][ 0 ], array( $_smarty_tpl->tpl_vars['submissionEmail']->value->getSubject() ));?>

	</h2>
	<div class="date">
		<?php echo smarty_modifier_date_format($_smarty_tpl->tpl_vars['submissionEmail']->value->getDateSent(),$_smarty_tpl->tpl_vars['datetimeFormatShort']->value);?>

	</div>
	<div class="email_entry">
		<?php echo call_user_func_array($_smarty_tpl->registered_plugins[ 'modifier' ][ 'strip_unsafe_html' ][ 0 ], array( $_smarty_tpl->tpl_vars['submissionEmail']->value->getBody() ));?>

	</div>
</div>
<?php }
}
