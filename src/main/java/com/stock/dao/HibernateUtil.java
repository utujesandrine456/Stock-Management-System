package com.stock.dao;

import org.hibernate.SessionFactory;
import org.hibernate.boot.Metadata;
import org.hibernate.boot.MetadataSources;
import org.hibernate.boot.registry.StandardServiceRegistry;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;
import org.hibernate.cfg.Configuration;

public class HibernateUtil {
    private static SessionFactory sessionFactory;

    static {
        try {
            System.out.println("🔍 Looking for hibernate.cfg.xml...");

            // Method 1: Try with Configuration class
            try {
                Configuration config = new Configuration();
                config.configure("hibernate.cfg.xml");
                sessionFactory = config.buildSessionFactory();
                System.out.println("✅ Hibernate configured using hibernate.cfg.xml");
            } catch (Exception e1) {
                System.out.println("⚠️ Method 1 failed, trying Method 2...");

                // Method 2: Try with StandardServiceRegistry
                StandardServiceRegistry registry = new StandardServiceRegistryBuilder()
                        .configure("hibernate.cfg.xml")
                        .build();

                MetadataSources sources = new MetadataSources(registry);
                Metadata metadata = sources.getMetadataBuilder().build();

                sessionFactory = metadata.getSessionFactoryBuilder().build();
                System.out.println("✅ Hibernate configured using StandardServiceRegistry");
            }

            System.out.println("✅ Hibernate SessionFactory created successfully!");

        } catch (Throwable ex) {
            System.err.println("❌ Initial SessionFactory creation failed.");
            System.err.println("Error: " + ex.getMessage());
            ex.printStackTrace();
            throw new ExceptionInInitializerError(ex);
        }
    }

    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    public static void shutdown() {
        if (sessionFactory != null) {
            sessionFactory.close();
            System.out.println("Hibernate SessionFactory closed.");
        }
    }
}