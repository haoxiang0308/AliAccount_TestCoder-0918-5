{application, otp_app,
 [{description, "OTP Application with Supervision Tree"},
  {vsn, "1.0.0"},
  {registered, [otp_sup]},
  {applications, [kernel, stdlib]},
  {mod, {otp_app, []}},
  {env, []}
 ]}.