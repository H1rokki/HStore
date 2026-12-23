"use strict";

// Активные предложения из первого запроса ДЗ 3 после seed.sql.
const games = [
  { id: 1, title: "Grand Theft Auto V", platform: "Steam", price: 999, stock: 49 },
  { id: 35, title: "Tomb Raider (2013)", platform: "Steam", price: 499, stock: 49 },
  { id: 13, title: "Resident Evil 4", platform: "Steam", price: 1999, stock: 45 },
  { id: 3, title: "Red Dead Redemption 2", platform: "Steam", price: 1499, stock: 39 },
  { id: 37, title: "Rise of the Tomb Raider", platform: "Steam", price: 999, stock: 39 },
  { id: 19, title: "Resident Evil 7: Biohazard", platform: "Steam", price: 999, stock: 38 },
  { id: 6, title: "God of War", platform: "PlayStation", price: 2499, stock: 35 },
  { id: 18, title: "Resident Evil Village", platform: "PlayStation", price: 2499, stock: 35 },
  { id: 27, title: "Marvel's Spider-Man: Miles Morales", platform: "Steam", price: 1499, stock: 35 },
  { id: 7, title: "God of War Ragnarök", platform: "Steam", price: 2499, stock: 30 },
  { id: 23, title: "Marvel's Spider-Man Remastered", platform: "Steam", price: 1999, stock: 30 },
  { id: 40, title: "Shadow of the Tomb Raider", platform: "PlayStation", price: 1499, stock: 30 },
  { id: 26, title: "Marvel's Spider-Man 2", platform: "PlayStation", price: 3999, stock: 25 },
  { id: 10, title: "The Last of Us Part I", platform: "PlayStation", price: 3499, stock: 24 },
  { id: 30, title: "Silent Hill 2", platform: "PlayStation", price: 3499, stock: 21 },
  { id: 34, title: "Pragmata", platform: "PlayStation", price: 3499, stock: 21 },
  { id: 21, title: "Black Myth: Wukong", platform: "Steam", price: 2999, stock: 20 },
  { id: 12, title: "The Last of Us Part II Remastered", platform: "PlayStation", price: 3499, stock: 19 },
  { id: 31, title: "Silent Hill f", platform: "Steam", price: 2999, stock: 15 },
  { id: 15, title: "Resident Evil Requiem", platform: "Steam", price: 3499, stock: 14 },
  { id: 5, title: "God of War", platform: "Steam", price: 1499, stock: 1 },
  { id: 8, title: "God of War Ragnarök", platform: "PlayStation", price: 3499, stock: 1 },
  { id: 14, title: "Resident Evil 4", platform: "PlayStation", price: 2999, stock: 1 },
  { id: 29, title: "Silent Hill 2", platform: "Steam", price: 2499, stock: 1 },
  { id: 2, title: "Grand Theft Auto V", platform: "PlayStation", price: 1499, stock: 0 },
  { id: 4, title: "Red Dead Redemption 2", platform: "PlayStation", price: 2499, stock: 0 },
  { id: 9, title: "The Last of Us Part I", platform: "Steam", price: 2499, stock: 0 },
  { id: 11, title: "The Last of Us Part II Remastered", platform: "Steam", price: 2499, stock: 0 },
  { id: 16, title: "Resident Evil Requiem", platform: "PlayStation", price: 3999, stock: 0 },
  { id: 17, title: "Resident Evil Village", platform: "Steam", price: 1499, stock: 0 },
  { id: 20, title: "Resident Evil 7: Biohazard", platform: "PlayStation", price: 1499, stock: 0 },
  { id: 22, title: "Black Myth: Wukong", platform: "PlayStation", price: 3499, stock: 0 },
  { id: 24, title: "Marvel's Spider-Man Remastered", platform: "PlayStation", price: 2999, stock: 0 },
  { id: 25, title: "Marvel's Spider-Man 2", platform: "Steam", price: 2999, stock: 0 },
  { id: 28, title: "Marvel's Spider-Man: Miles Morales", platform: "PlayStation", price: 1999, stock: 0 },
  { id: 32, title: "Silent Hill f", platform: "PlayStation", price: 3499, stock: 0 },
  { id: 33, title: "Pragmata", platform: "Steam", price: 2999, stock: 0 },
  { id: 36, title: "Tomb Raider (2013)", platform: "PlayStation", price: 999, stock: 0 },
  { id: 38, title: "Rise of the Tomb Raider", platform: "PlayStation", price: 1499, stock: 0 },
  { id: 39, title: "Shadow of the Tomb Raider", platform: "Steam", price: 999, stock: 0 }
];
const customers = [
  { id: 1, name: "Александр Орлов" },
  { id: 2, name: "Мария Васильева" },
  { id: 3, name: "Екатерина Морозова" },
  { id: 4, name: "Даниил Павлов" },
  { id: 5, name: "Анастасия Соколова" },
  { id: 6, name: "Михаил Козлов" },
  { id: 7, name: "Полина Новикова" },
  { id: 8, name: "Артём Фёдоров" },
  { id: 9, name: "Виктория Зайцева" },
  { id: 10, name: "Кирилл Волков" },
  { id: 11, name: "Дарья Петрова" },
  { id: 12, name: "Роман Семёнов" },
  { id: 13, name: "София Кузнецова" },
  { id: 14, name: "Илья Попов" },
  { id: 15, name: "Алина Михайлова" },
  { id: 16, name: "Егор Богданов" },
  { id: 17, name: "Ксения Виноградова" },
  { id: 18, name: "Тимур Голубев" },
  { id: 19, name: "Валерия Андреева" },
  { id: 20, name: "Никита Сергеев" }
];
const employees = [{ id: 2, name: "Алексей Смирнов" }];

// Храним только новые заказы. В исходной базе последние номера 20 и 27.
const orders = [];
const orderItems = [];
const basket = new Map([[1, 1], [3, 1]]);
const find = selector => document.querySelector(selector);
const form = find("#order");
const buyer = form.elements.customer;
const search = find("#search");
const platform = find("#platform");
const rub = value => value.toLocaleString("ru-RU") + " ₽";
const gameById = id => games.find(game => game.id === id);

for (const customer of customers) {
  buyer.add(new Option(customer.name, customer.id));
}
buyer.value = "1";

// Платформа в строке меняет просмотр предложения, но не состав заказа.
const selectedOffers = new Map();

function renderCatalog() {
  const query = search.value.trim().toLowerCase().replace(/^№\s*/, "");
  const byId = /^\d+$/.test(query);
  const groups = new Map();
  for (const game of games) {
    if (platform.value && platform.value !== game.platform) continue;
    if (byId ? game.id !== Number(query) : !game.title.toLowerCase().includes(query)) continue;
    if (!groups.has(game.title)) groups.set(game.title, []);
    groups.get(game.title).push(game);
  }

  find(".badge").textContent = groups.size;
  find("#nothing").hidden = groups.size > 0;
  const results = find("#results");
  results.replaceChildren();
  for (const [title, offers] of groups) {
    const row = document.createElement("div");
    row.className = "row";
    row.innerHTML = `
      <input type="checkbox" name="game" form="order">
      <div class="product"><label>${title}</label>
        <select aria-label="Платформа для ${title}"></select>
        <small class="pending"></small>
      </div>
      <b></b><span class="stock"></span><span class="status"></span>`;
    const box = row.querySelector("input");
    const select = row.querySelector("select");
    const coverId = Math.min(...games.filter(game => game.title === title).map(game => game.id));
    box.after(find("#art-" + coverId).content.cloneNode(true));
    for (const game of offers) {
      select.add(new Option(game.platform + " · № " + game.id, game.id));
    }
    if (offers.length === 1) select.disabled = true;
    else if (selectedOffers.has(title)) select.value = selectedOffers.get(title);

    function showOffer() {
      const game = gameById(Number(select.value));
      box.id = "game-" + game.id;
      box.value = game.id;
      box.checked = basket.has(game.id);
      box.disabled = game.stock === 0;
      row.querySelector("label").htmlFor = box.id;
      row.querySelector("b").textContent = rub(game.price);
      row.querySelector(".stock").textContent = game.stock;
      row.querySelector(".status").textContent = game.stock ? "В наличии" : "Нет ключей";
      const last = orderItems.findLast(item => item.gameId === game.id);
      row.querySelector(".pending").textContent = last ? "В заказе № " + last.orderId : "";
    }
    select.onchange = () => {
      selectedOffers.set(title, Number(select.value));
      showOffer();
    };
    box.onchange = () => {
      const id = Number(box.value);
      if (box.checked) basket.set(id, 1);
      else basket.delete(id);
      renderBasket();
    };
    row.onclick = event => {
      if (!event.target.closest("select, label, input")) box.click();
    };
    showOffer();
    results.append(row);
  }
}

function updateTotal() {
  let total = 0;
  for (const [id, quantity] of basket) total += gameById(id).price * quantity;
  find("#total").textContent = rub(total);
}

function renderBasket() {
  const list = find("#basket");
  list.replaceChildren();
  find("#error").textContent = "";
  if (!basket.size) list.innerHTML = '<p class="empty">Выберите игру в каталоге</p>';
  for (const [id, quantity] of basket) {
    const game = gameById(id);
    const line = document.createElement("div");
    line.className = "item";
    line.innerHTML = `
      <label for="qty-${id}">${game.title}<small>${game.platform} · ${rub(game.price)} за копию</small></label>
      <select id="qty-${id}" name="qty_${id}" aria-label="Количество копий ${game.title}, ${game.platform}"></select>
      <button type="button" class="remove" aria-label="Убрать ${game.title}, ${game.platform}">×</button>`;
    const select = line.querySelector("select");
    for (let n = 1; n <= game.stock; n++) select.add(new Option(n, n));
    select.value = quantity;
    select.onchange = () => {
      basket.set(id, Number(select.value));
      updateTotal();
    };
    line.querySelector("button").onclick = () => {
      basket.delete(id);
      renderBasket();
      renderCatalog();
    };
    list.append(line);
  }
  updateTotal();
}

function renderOrders() {
  find("#summary").textContent = "Заказы за сеанс · " + orders.length;
  const history = find("#history");
  history.replaceChildren();
  for (const order of [...orders].reverse()) {
    const customer = customers.find(c => c.id === order.customerId);
    const lines = orderItems.filter(item => item.orderId === order.id);
    const card = document.createElement("details");
    card.open = !history.children.length;
    card.innerHTML = `
      <summary><strong>Заказ № ${order.id} оформлен</strong>
        <small>${customer.name} · ${order.createdAt.toLocaleString("ru-RU")}</small>
      </summary>`;
    for (const item of lines) {
      const game = gameById(item.gameId);
      card.insertAdjacentHTML("beforeend", `
        <div class="line"><span>${game.title}<small>${game.platform} · № ${game.id} · ${item.quantity} шт.</small></span>
        <b>${rub(item.quantity * item.unitPrice)}</b></div>`);
    }
    card.insertAdjacentHTML("beforeend", `
      <div class="receipt"><span>${order.status}</span><strong>${rub(order.total)}</strong></div>`);
    history.append(card);
  }
  history.scrollIntoView({block: "nearest"});
}

function clearBuyerError() {
  find("#buyer-error").textContent = "";
  buyer.removeAttribute("aria-invalid");
}

form.onsubmit = event => {
  event.preventDefault();
  clearBuyerError();
  const error = find("#error");
  error.textContent = "";
  const customerId = Number(buyer.value);
  const employeeId = Number(form.elements.employee.value);
  if (!customers.some(customer => customer.id === customerId)) {
    find("#buyer-error").textContent = "Выберите покупателя из списка, чтобы оформить заказ.";
    buyer.setAttribute("aria-invalid", "true");
    buyer.focus();
    return;
  }
  if (!employees.some(employee => employee.id === employeeId)) {
    error.textContent = "Менеджер не найден. Проверьте данные сотрудника.";
    return;
  }
  if (!basket.size) {
    error.textContent = "Отметьте хотя бы одну доступную игру в каталоге.";
    return;
  }

  // Как в ДЗ 5, сначала проверяем весь заказ. Map исключает повтор игры.
  const orderId = 21 + orders.length;
  const lines = [];
  let total = 0;
  for (const [gameId, quantity] of basket) {
    const game = gameById(gameId);
    if (!game || !Number.isInteger(quantity) || quantity < 1 || quantity > game.stock) {
      error.textContent = "Проверьте игру № " + gameId + " и выберите доступное количество копий.";
      return;
    }
    lines.push({ id: 28 + orderItems.length + lines.length, orderId, gameId, quantity, unitPrice: game.price });
    total += quantity * game.price;
  }

  // Ключи выдаются после оплаты. Оформление заказа не меняет остаток.
  orders.push({ id: orderId, customerId, employeeId, createdAt: new Date(), status: "Ожидает оплаты", total });
  orderItems.push(...lines);
  basket.clear();
  buyer.value = "";
  renderCatalog();
  renderBasket();
  renderOrders();
};

buyer.onchange = clearBuyerError;
search.oninput = renderCatalog;
platform.onchange = renderCatalog;
find("#clear").onclick = () => {
  search.value = "";
  platform.value = "";
  renderCatalog();
  search.focus();
};
renderCatalog();
renderBasket();
