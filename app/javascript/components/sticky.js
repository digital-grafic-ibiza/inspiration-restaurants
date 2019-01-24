const sticky = () => {
  if (screen.width > 568) {
     // When the user scrolls the page, execute myFunction
    window.onscroll = function() {myFunction()};
     // Get the filter-form
    var filterForm = document.getElementById("filterFormContainer");
     // Get the offset position of the filter-form
    var sticky = filterForm.offsetTop;
     // Add the sticky class to the filter-form when you reach its scroll position. Remove "sticky" when you leave the scroll position
    function myFunction() {
      if (window.pageYOffset >= sticky) {
        filterForm.classList.add("sticky")
      } else {
        filterForm.classList.remove("sticky");
      }
    }
  } else {

  }
};

export { sticky };

