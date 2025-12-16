sap.ui.define([
    "sap/ui/core/mvc/Controller"
], (Controller) => {
    "use strict";

    return Controller.extend("purchaseorder.controller.second", {
        onInit() {
            this.oRoute = this.getOwnerComponent().getRouter();
        },
        press:function(){
            console.log("Clicked")
            this.oRoute.navTo("TitleView")
        }
    });
});