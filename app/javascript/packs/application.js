/* eslint no-console:0 */
// This file is automatically compiled by Webpack, along with any other files
// present in this directory. You're encouraged to place your actual application logic in
// a relevant structure within app/javascript and only use these pack files to reference
// that code so it'll be compiled.
//
// To reference this file, add <%= javascript_pack_tag 'application' %> to the appropriate
// layout file, like app/views/layouts/application.html.erb

// Uncomment to copy all static images under ../images to the output folder and reference
// them with the image_pack_tag helper in views (e.g <%= image_pack_tag 'rails.png' %>)
// or the `imagePath` JavaScript helper below.
//
// const images = require.context('../images', true)
// const imagePath = (name) => images(name, true)

document.addEventListener('DOMContentLoaded', function () {
  const modal = document.getElementById('discountModal');
  const modals = document.querySelectorAll(".modal"); 
  const emailInput = document.getElementById('emailInput');
  const campaignIdInput = document.getElementById('campaignId');
  const form = document.getElementById('discountForm');
  const successModal = document.getElementById('successModal');
  const successMessage = document.getElementById('successMessage');
  const newCampaignButton = document.querySelector('.new-campaign-button');
  const newCampaignModal = document.getElementById('newCampaignModal');
  const closeModal = document.getElementById("closeModal");

  document.querySelectorAll('.show-button').forEach((button) => {
    button.addEventListener('click', function () {
      console.log('clicked');
      const campaignId = this.getAttribute('data-campaign-id');
      campaignIdInput.value = campaignId;
      modal.classList.remove('hidden');
      modal.classList.add('flex');
    });
  });

  // !modal.addEventListener("click", function (event) {
  //   modal.classList.add("hidden")
  // });

  window.closeModal = function () {
    modal.classList.add('hidden');
  };

  form.addEventListener('submit', function (event) {
    event.preventDefault();

    const email = emailInput.value;
    const campaignId = campaignIdInput.value;

    fetch(`/campaigns/${campaignId}/discount_codes`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'X-CSRF-Token': document.querySelector("meta[name='csrf-token']")
          .content,
      },
      body: JSON.stringify({ email: email }),
    })
      .then((response) => response.json())
      .then((data) => {
        if (data.error) {
          alert(data.error);
        } else {
          successMessage.textContent = `Your discount code is: ${data.discount_code}`;
          successModal.classList.remove('hidden');
          successModal.classList.add('flex');
          closeModal();
        }
      })
      .catch((error) => console.error('Error:', error));
  });

  !successModal.addEventListener('click', () => {
    successModal.classList.add('hidden');
  });

  newCampaignButton.addEventListener('click', () =>  {
    console.log("clicked button");
    newCampaignModal.classList.remove('hidden');
    newCampaignModal.classList.add('flex');
  })

  if (closeModal) {
    closeModal.addEventListener("click", function () {
      newCampaignModal.classList.add("hidden");
    });
  }

  document.addEventListener("keydown", function (event) {
    if (event.key === "Escape") {
      modals.forEach((modal) => modal.classList.add("hidden"));
    }
  });
});
