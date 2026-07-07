FROM payara/server-full:5.2021.1

COPY --chown=payara:payara docker/payara-petstore/init_0_patch_h2_cmp.sh /opt/payara/scripts/init_0_patch_h2_cmp.sh
COPY --chown=payara:payara docker/payara-petstore/init_0_create_jdbc_resources.sh /opt/payara/scripts/init_0_create_jdbc_resources.sh
COPY --chown=payara:payara docker/payara-petstore/init_0_create_jms_resources.sh /opt/payara/scripts/init_0_create_jms_resources.sh
COPY --chown=payara:payara docker/payara-petstore/init_0_create_file_users.sh /opt/payara/scripts/init_0_create_file_users.sh
COPY --chown=payara:payara docker/payara-petstore/patch_ear_cmp.sh /opt/payara/patch_ear_cmp.sh
COPY --chown=payara:payara docker/payara-petstore/patch_supplier_xml_validation.sh /opt/payara/patch_supplier_xml_validation.sh
COPY --chown=payara:payara docker/payara-petstore/patch_tpa_lineitem_utils.sh /opt/payara/patch_tpa_lineitem_utils.sh
COPY --chown=payara:payara docker/payara-petstore/descriptors /opt/payara/petstore-descriptors
COPY --chown=payara:payara petstore.ear /opt/payara/deployments/petstore.ear
COPY --chown=payara:payara opc.ear /opt/payara/deployments/opc.ear
COPY --chown=payara:payara supplier.ear /opt/payara/deployments/supplier.ear
COPY --chown=payara:payara petstoreadmin.ear /opt/payara/deployments/petstoreadmin.ear

RUN chmod +x /opt/payara/scripts/init_0_patch_h2_cmp.sh \
    /opt/payara/scripts/init_0_create_jdbc_resources.sh \
    /opt/payara/scripts/init_0_create_jms_resources.sh \
    /opt/payara/scripts/init_0_create_file_users.sh \
    /opt/payara/patch_ear_cmp.sh \
    /opt/payara/patch_supplier_xml_validation.sh \
    /opt/payara/patch_tpa_lineitem_utils.sh \
  && /opt/payara/patch_ear_cmp.sh /opt/payara/deployments/petstore.ear jdbc/petstore/PetStoreDB \
    customer-ejb.jar signon-ejb.jar uidgen-ejb.jar asyncsender-ejb.jar catalog-ejb.jar petstore.war \
  && /opt/payara/patch_ear_cmp.sh /opt/payara/deployments/opc.ear jdbc/opc/OPCDB \
    opc-ejb.jar po-ejb.jar processmanager-ejb.jar mailer-ejb.jar \
  && /opt/payara/patch_tpa_lineitem_utils.sh /opt/payara/deployments/opc.ear \
  && /opt/payara/patch_ear_cmp.sh /opt/payara/deployments/supplier.ear jdbc/supplier/SupplierDB \
    supplier-ejb.jar supplierpo-ejb.jar processmanager-ejb.jar \
  && /opt/payara/patch_supplier_xml_validation.sh /opt/payara/deployments/supplier.ear \
  && /opt/payara/patch_tpa_lineitem_utils.sh /opt/payara/deployments/supplier.ear \
  && /opt/payara/patch_ear_cmp.sh /opt/payara/deployments/petstoreadmin.ear admin \
    asyncsender-ejb.jar
