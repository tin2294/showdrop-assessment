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
  // Discounts
  const modal = document.getElementById('discountModal');
  const modals = document.querySelectorAll(".modal"); 
  const emailInput = document.getElementById('emailInput');
  const campaignIdInput = document.getElementById('campaignId');
  const form = document.getElementById('discountForm');
  const successModal = document.getElementById('successModal');
  const successMessage = document.getElementById('successMessage');

  // Campaigns
  const newCampaignButton = document.querySelector('.new-campaign-button');
  const newCampaignModal = document.getElementById('newCampaignModal');
  const closeModal = document.getElementById("closeModal");
  const campaignForm = newCampaignModal.querySelector("form");
  const campaignList = document.getElementById("campaignList");

  // User forms
  const authModal = document.getElementById('authModal');
  const loginModalButton = document.getElementById('loginModalButton');
  const loginForm = document.getElementById('loginForm');
  const signUpForm = document.getElementById('signUpForm');
  const showSignUpFormButton = document.getElementById('showSignUpForm');
  const showLoginFormButton = document.getElementById('showLoginForm');
  const closeAuthModal = document.getElementById('closeAuthModal');

  if (loginModalButton) {
    loginModalButton.addEventListener('click', () => {
      authModal.classList.remove("hidden");
      authModal.classList.add("flex");
    })
  }

  if (closeAuthModal) {
    closeAuthModal.addEventListener('click', () => {
      authModal.classList.add("hidden");
      authModal.classList.remove("flex");
    })
  }

  if (showLoginFormButton) {
    showLoginFormButton.addEventListener('click', () => {
      loginForm.classList.remove("hidden");
      signUpForm.classList.add("hidden");
    })
  }

  if (showSignUpFormButton) {
    showSignUpFormButton.addEventListener('click', () => {
      loginForm.classList.add("hidden");
      signUpForm.classList.remove("hidden");
    })
  }

  const flashContainer = document.createElement("div");
  flashContainer.className = "fixed top-4 left-1/2 transform -translate-x-1/2 z-50";
  document.body.prepend(flashContainer);

  if (newCampaignButton) {
    newCampaignButton.addEventListener("click", () => {
      newCampaignModal.classList.remove("hidden");
      newCampaignModal.classList.add("flex");
    });
  }

  // Try me buttons
  document.querySelectorAll('.show-button').forEach((button) => {
    button.addEventListener('click', function () {
      const campaignId = this.getAttribute('data-campaign-id');
      campaignIdInput.value = campaignId;
      modal.classList.remove('hidden');
      modal.classList.add('flex');
    });
  });

  if (closeModal) {
    closeModal.addEventListener("click", () => {
      newCampaignModal.classList.add("hidden");
    });
  }

  if (campaignForm) {
    campaignForm.addEventListener("submit", function (event) {
      event.preventDefault();

      fetch(campaignForm.action, {
        method: "POST",
        body: new FormData(campaignForm),
        headers: {
          "X-Requested-With": "XMLHttpRequest",
        },
      })
        .then((response) => response.json())
        .then((data) => {
          if (data.error) {
            alert(data.error);
          } else {
            newCampaignModal.classList.add("hidden");
            campaignForm.reset();

            flashContainer.innerHTML = `
              <div class="bg-blue-500 text-white p-3 rounded-md shadow-md text-center">
                Campaign successfully created!
              </div>
            `;

            setTimeout(() => {
              flashContainer.innerHTML = "";
            }, 3000);
            fetch("/campaigns")
              .then((response) => response.text())
              .then((html) => {
                const parser = new DOMParser();
                const doc = parser.parseFromString(html, "text/html");
                const updatedList = doc.getElementById("campaignList");
                if (updatedList) {
                  campaignList.innerHTML = updatedList.innerHTML;
                }
              })
          }
        })
        .catch((error) => console.error("Error:", error));
    });
  }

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
          modal.classList.remove('flex');
          modal.classList.add('hidden');
        }
      })
      .catch((error) => console.error('Error:', error));
  });

  !successModal.addEventListener('click', () => {
    successModal.classList.add('hidden');
  });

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
