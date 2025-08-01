package com.cap.finalexam.purchaseorder.handlers;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Select;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.services.draft.DraftNewEventContext;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservice.Order;
import cds.gen.mainservice.Order_;

@Component
@ServiceName("MainService")
public class CreateOrderHandler implements EventHandler{

    @Autowired
    private PersistenceService db;

    @Before
    public void beforeCreateOrder(DraftNewEventContext context, Order order) {
        CqnSelect search = Select.from(Order_.CDS_NAME).columns(c -> c.get("OrderNumber")).orderBy(o -> o.get("OrderNumber").desc());
        Optional<Order> lastOrder = db.run(search).first(Order.class);
        if (lastOrder.isPresent()) {
            String id_last = lastOrder.get().getOrderNumber();
            Long id_int = Long.parseLong(id_last);
            String id = String.valueOf(id_int + 1) ;
            order.setOrderNumber(id);
        } else {
            order.setOrderNumber("4500000001");
        }
    }
}
