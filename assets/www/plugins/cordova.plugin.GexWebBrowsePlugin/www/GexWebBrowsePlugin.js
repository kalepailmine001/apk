cordova.define("cordova.plugin.GexWebBrowsePlugin", function(require, exports, module) {
var exec = require('cordova/exec')

var GexWebBrowsePlugin = {
	/**
	 *  进入原生链接网页Web界面
	 *  @param webLoadType WebView加载的方式，传值如下，selfUrl：用WebView加载URL；selfHtml：用WebView加载HTML文本,默认selfUrl system:调用系统浏览器加载url
	 *  @param url WebView加载的URL
	 *  @param htmlString WebView加载的HTML文本
	 *  @param tokenString token值
	 *  @param success 成功回调
	 *  @param error 错误回调
	 */
	openWebUrl: function (webLoadType, url, htmlString, tokenString, success, error) {
		return exec(success, error, 'GexWebBrowsePlugin', 'openWebUrl', [webLoadType, url, htmlString, tokenString])
	},

	/**
	 *  关闭原生链接网页Web界面
	 */
	closeWebUrl: function () {
		return exec(null, null, 'GexWebBrowsePlugin', 'closeWebUrl', [])
	},
	/**
	 *  WebView发送JavaScript代码给网页
	 *  @param jsCode JavaScript代码
	 */
	sendJsContentToWeb: function (jsCode) {
		return exec(null, null, 'GexWebBrowsePlugin', 'sendJsContentToWeb', [jsCode])
	}
}

module.exports = GexWebBrowsePlugin
});
