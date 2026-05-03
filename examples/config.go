package main

import (
	"fmt"

	"restkit/auth"
	"restkit/config"
	"restkit/integrations/twilio"
	"restkit/sqldb"
)

// Set environment variables or add a .env with following values
// ENV=development
// DB_PASSWORD=gorestkit
// AUTH_SECRETKEY=secret
// AUTH_TWILIO_AUTHTOKEN=your-twillio-auth-token

type Config struct {
	DB     sqldb.Config
	Twilio twilio.Config
	Auth   auth.Config
	config.BaseConfig
}

func (c *Config) EnvPath() string    { return "../.env" }
func (c *Config) SourcePath() string { return fmt.Sprintf("./%s.yml", c.Env) }
