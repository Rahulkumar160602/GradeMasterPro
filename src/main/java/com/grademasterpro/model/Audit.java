package com.grademasterpro.model;

import java.util.Date;

public class Audit {
    private Integer id;
    private String username;
    private String action;
    private Date actionTime;
    private String details;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getAction() { return action; }
    public void setAction(String action) { this.action = action; }
    public Date getActionTime() { return actionTime; }
    public void setActionTime(Date actionTime) { this.actionTime = actionTime; }
    public String getDetails() { return details; }
    public void setDetails(String details) { this.details = details; }
}
