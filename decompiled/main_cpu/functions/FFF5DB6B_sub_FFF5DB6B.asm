; ============================================================================
; Function: sub_FFF5DB6B
; Address:  0xFFF5DB6B - 0xFFF5DB71 (size=6 bytes, chunks=1)
; Callers (31):
;   <- 0xFFF5DC2C (sub_FFF5DC0C) [Code_Near_Jump]
;   <- 0xFFF5DC5F (sub_FFF5DC2F) [Code_Near_Jump]
;   <- 0xFFF5DC81 (sub_FFF5DC62) [Code_Near_Jump]
;   <- 0xFFF5DCA8 (sub_FFF5DC84) [Code_Near_Jump]
;   <- 0xFFF5DE67 (sub_FFF5DD10) [Code_Near_Call]
;   <- 0xFFF5DEBA (sub_FFF5DE6D) [Code_Near_Jump]
;   <- 0xFFF5DEEB (sub_FFF5DEBD) [Code_Near_Jump]
;   <- 0xFFF5DF39 (sub_FFF5DEEE) [Code_Near_Jump]
;   <- 0xFFF5DF45 (sub_FFF5DF3C) [Code_Near_Jump]
;   <- 0xFFF5DF76 (sub_FFF5DF48) [Code_Near_Jump]
;   <- 0xFFF5DFA7 (sub_FFF5DF79) [Code_Near_Jump]
;   <- 0xFFF5E005 (sub_FFF5DFEC) [Code_Near_Jump]
;   <- 0xFFF5E032 (sub_FFF5E021) [Code_Near_Jump]
;   <- 0xFFF5E076 (sub_FFF5E064) [Code_Near_Jump]
;   <- 0xFFF5E082 (sub_FFF5E079) [Code_Near_Jump]
;   <- 0xFFF5E08E (sub_FFF5E085) [Code_Near_Jump]
;   <- 0xFFF5E0A2 (sub_FFF5E091) [Code_Near_Jump]
;   <- 0xFFF5E0BB (sub_FFF5E0A5) [Code_Near_Jump]
;   <- 0xFFF5E0D4 (sub_FFF5E0BE) [Code_Near_Jump]
;   <- 0xFFF5E0ED (sub_FFF5E0D7) [Code_Near_Jump]
;   <- 0xFFF5E114 (sub_FFF5E0F0) [Code_Near_Jump]
;   <- 0xFFF5E137 (sub_FFF5E117) [Code_Near_Jump]
;   <- 0xFFF5E172 (sub_FFF5E13A) [Code_Near_Jump]
;   <- 0xFFF5E19E (sub_FFF5E175) [Code_Near_Jump]
;   <- 0xFFF5E1CA (sub_FFF5E1A1) [Code_Near_Jump]
;   <- 0xFFF5E1DE (sub_FFF5E1CD) [Code_Near_Jump]
;   <- 0xFFF5E20A (sub_FFF5E1E1) [Code_Near_Jump]
;   <- 0xFFF5E22E (sub_FFF5E20D) [Code_Near_Jump]
;   <- 0xFFF5E242 (sub_FFF5E231) [Code_Near_Jump]
;   <- 0xFFF5E25E (sub_FFF5E245) [Code_Near_Jump]
;   <- 0xFFF5E27A (sub_FFF5E261) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF5DB6B:
  ; XREF IN: 0xFFF5DC2C(Code_Near_Jump), 0xFFF5DC5F(Code_Near_Jump), 0xFFF5DC81(Code_Near_Jump), 0xFFF5DCA8(Code_Near_Jump), 0xFFF5DE67(Code_Near_Call), 0xFFF5DEBA(Code_Near_Jump), 0xFFF5DEEB(Code_Near_Jump), 0xFFF5DF39(Code_Near_Jump), ... (+23)
  FFF5DB6B  6661              mov.l   #6, r1
  FFF5DB6D  04E32AFA          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
