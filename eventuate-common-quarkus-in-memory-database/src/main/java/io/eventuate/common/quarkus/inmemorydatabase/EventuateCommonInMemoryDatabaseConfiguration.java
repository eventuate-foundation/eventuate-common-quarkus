package io.eventuate.common.quarkus.inmemorydatabase;

import io.eventuate.common.database.inmemorydatabase.EventuateDatabaseScriptSupplier;
import io.eventuate.common.database.jdbc.EventuateJdbcStatementExecutor;
import io.eventuate.common.database.jdbc.EventuateTransactionTemplate;
import io.quarkus.runtime.Startup;

import jakarta.annotation.PostConstruct;
import jakarta.enterprise.inject.Instance;
import jakarta.inject.Inject;
import jakarta.inject.Singleton;

@Startup
@Singleton
public class EventuateCommonInMemoryDatabaseConfiguration {

  @Inject
  Instance<EventuateDatabaseScriptSupplier> scripts;

  @Inject
  EventuateJdbcStatementExecutor eventuateJdbcStatementExecutor;

  @Inject
  EventuateTransactionTemplate eventuateTransactionTemplate;

  @PostConstruct
  public void dataSource() {
    new EmbeddedDatabaseBuilder(scripts.stream(), eventuateJdbcStatementExecutor, eventuateTransactionTemplate).build();
  }
}
