# Kanade Rent Script

A lightweight and customizable Vehicle Rent system for FiveM, designed for smooth integration, high performance, and easy configuration.

---

## 📥 Download & Installation

Follow these steps to install the script on your FiveM server.

### **1. Download the Script**

You can download the latest version of the Kanade Rent script here:

**[Download Kanade Cityhall](https://github.com/kanadescripts/-ESX-Kanade-Rent)**


---

## 📦 Installation Guide

### **2. Extract the Files**

* Extract the downloaded `.zip` file.
* Move the folder `kanade-rent` into your server's `resources` directory.

### **3. Check Resource Name**

Make sure the folder name is exactly:

```
kanade-rent
```

### **4. Add to server.cfg**

Add the following line to your `server.cfg`:

```
ensure kanade-rent
```

---

## 🔧 Configuration

The script is fully customizable.

### **config.lua**

Inside the resource, open the `cl_config.lua` file to adjust settings:

* NPC Settings
* Notifications
* Blip Settings
* Vehicle Settings

Example:

```lua

configNPC = {
    model = "g_m_m_armgoon_01",
    coords = vector4(-832.4382, -2348.7957, 14.3780, 256.6260),
    uitext = "Press [E] to rent a vehicle",
    title = "Vehicle Rent",
    opentext = "You can now rent a vehicle!"
}

configBlip = {
    sprite = 225,
    scale = 1.0,
    colour = 5,
    shortrange = false,
    label = "Vehicle Rent"
}

configRent = {
    title = "Vehicle Rent",
    car1label = "Panto",
    car1name = "panto",
    car1price = 250,
    car1pricelabel = "250$",
    spawnpos = vector4(-823.7405, -2358.4482, 14.6087, 331.4746),
    car2label = "Adder",
    car2name = "adder",
    car2price = 400,
    car2pricelabel = "400$"

}
```

After that, open the file `sv_config.lua` and adjust settings:

* Prices
* Money Item Name
* Vehicle Labels
* Rent Label

Example:

```lua

Config = {
    moneyitemname = "money",
    car1price = 250,
    car1label = "panto",
    rentlabel = "Vehicle Rent",
    car1pricelabel = "250$",
    car2price = 400,
    car2label = "adder",
    car2pricelabel = "400$",
    car2labell = "Adder"
}
```

---

## 🧩 Dependencies

* ESX Framework
* OX Inventory
* OX Lib

---

## ▶️ Features

* Rent 2 Different Vehicles

---

## 🛠️ Support

If you need support, open a ticket in our Discord:
**[Kanade Scripts Discord](https://discord.gg/rQ7X742NdX)**

---

## 💬 Credits

Developed by **Kanade Scripts**.

Thank you for using Kanade Cityhall! If you enjoy it, consider supporting us by joining our discord server!
