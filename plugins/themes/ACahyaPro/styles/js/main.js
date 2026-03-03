//----------------------------------------
// Pecah Keyword
//----------------------------------------

var allTheData = document
  .querySelector(".daftarkeyword")
  .textContent.trim()
  .split(",");
var separateList = '<div class="keywordku">';
allTheData.forEach(function (value) {
  separateList += "<div>" + value + "</div>";
});
separateList += "</div>";
document.querySelector(".daftarkeyword").innerHTML = separateList;
