package com.cap.finalexam.purchaseorder.handlers;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Select;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.services.draft.DraftNewEventContext;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.db.schema.OrderItem;
import cds.gen.mainservice.OrderItem_;

@Component
@ServiceName("MainService")
public class CreateOItemHandler {

    @Autowired
    private PersistenceService db;

    @Before
    public void beforeCreateOrderItem(DraftNewEventContext context, OrderItem order) {
        String orderNumber = order.getOrderNumberOrderNumber();
        // System.out.println("Order Number: " + orderNumber);
        CqnSelect search = Select.from(OrderItem_.CDS_NAME).columns(c -> c.get("OrderItemNumber"))
        .where(o -> o.get("OrderNumber_OrderNumber").eq(orderNumber))
        .orderBy(o -> o.get("OrderItemNumber").desc());
        Optional<OrderItem> lastOrder = db.run(search).first(OrderItem.class);
        if (lastOrder.isPresent()) {
            Integer id_last = lastOrder.get(). getOrderItemNumber();
            Integer id = Integer.valueOf(id_last + 10);
            order.setOrderItemNumber(id);
        } else {
            order.setOrderItemNumber(10);
        }
    }
}
