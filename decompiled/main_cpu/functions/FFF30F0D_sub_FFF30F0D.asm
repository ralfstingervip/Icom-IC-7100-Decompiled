; ============================================================================
; Function: sub_FFF30F0D
; Address:  0xFFF30F0D - 0xFFF30F6A (size=93 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9FE (sub_FFF3B9FE) [Code_Near_Jump]
; Callees (7):
;   -> 0xFFF5595C (sub_FFF5595C) [Code_Near_Call]
;   -> 0xFFF559A9 (sub_FFF559A9) [Code_Near_Call]
;   -> 0xFFF5BBD1 (sub_FFF5BBD1) [Code_Near_Call]
;   -> 0xFFF548F6 (sub_FFF548F6) [Code_Near_Call]
;   -> 0xFFF54CBF (sub_FFF54CBF) [Code_Near_Call]
;   -> 0xFFF5498B (sub_FFF5498B) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF30F0D:
  ; XREF IN: 0xFFF3B9FE(Code_Near_Jump)
  FFF30F0D  7EA6              push.l  r6
  FFF30F0F  7100E0            add     #-20h, sp, sp
  FFF30F12  054A4A02          bsr.a   sub_FFF5595C  ; XREF OUT: 0xFFF5595C:sub_FFF5595C
  FFF30F16  EF16              mov.l   r1, r6
  FFF30F18  05914A02          bsr.a   sub_FFF559A9  ; XREF OUT: 0xFFF559A9:sub_FFF559A9
  FFF30F1C  EF13              mov.l   r1, r3
  FFF30F1E  EF01              mov.l   sp, r1
  FFF30F20  EF62              mov.l   r6, r2
  FFF30F22  05AFAC02          bsr.a   sub_FFF5BBD1  ; XREF OUT: 0xFFF5BBD1:sub_FFF5BBD1
  FFF30F26  FB1267B10000      mov.l   #byte_B167, r1  ; XREF OUT: 0x0000B167:byte_B167
  FFF30F2C  71020E            add     #20h+var_12, sp, r2
  FFF30F2F  754310            mov.l   #10h, r3
  FFF30F32  7F8F              smovf
  FFF30F34  FB1277B10000      mov.l   #byte_B177, r1  ; XREF OUT: 0x0000B177:byte_B177
  FFF30F3A  710208            add     #20h+var_18, sp, r2
  FFF30F3D  6633              mov.l   #3, r3
  FFF30F3F  7F8F              smovf
  FFF30F41  FB127AB10000      mov.l   #byte_B17A, r1  ; XREF OUT: 0x0000B17A:byte_B17A
  FFF30F47  71020B            add     #20h+var_15, sp, r2
  FFF30F4A  6633              mov.l   #3, r3
  FFF30F4C  7F8F              smovf
  FFF30F4E  710204            add     #20h+var_1C, sp, r2
  FFF30F51  EF01              mov.l   sp, r1
  FFF30F53  05A33902          bsr.a   sub_FFF548F6  ; XREF OUT: 0xFFF548F6:sub_FFF548F6
  FFF30F57  6611              mov.l   #1, r1
  FFF30F59  05663D02          bsr.a   sub_FFF54CBF  ; XREF OUT: 0xFFF54CBF:sub_FFF54CBF
  FFF30F5D  052E3A02          bsr.a   sub_FFF5498B  ; XREF OUT: 0xFFF5498B:sub_FFF5498B
  FFF30F61  6601              mov.l   #0, r1
  FFF30F63  05F677FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF30F67  3F6609            rtsd    #24h, r6-r6
