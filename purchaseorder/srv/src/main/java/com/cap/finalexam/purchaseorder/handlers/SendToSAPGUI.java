package com.cap.finalexam.purchaseorder.handlers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Update;
import com.sap.cds.ql.cqn.CqnUpdate;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.On;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservice.Order;
import cds.gen.mainservice.OrderSendToSAPGUIContext;
import cds.gen.mainservice.Order_;

@Component
@ServiceName("MainService")
public class SendToSAPGUI implements EventHandler{

    @Autowired
    private PersistenceService db;

    @On(event = OrderSendToSAPGUIContext.CDS_NAME, entity = Order_.CDS_NAME)
    public void setCancelReservation(OrderSendToSAPGUIContext context){
        Order reservations = db.run(context.getCqn()).single(Order.class);

        reservations.setSent(true);

        CqnUpdate cqn = Update.entity(Order_.CDS_NAME).entry(reservations);
        db.run(cqn);

        context.setCompleted();
    }

}
