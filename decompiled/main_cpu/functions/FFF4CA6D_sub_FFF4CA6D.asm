; ============================================================================
; Function: sub_FFF4CA6D
; Address:  0xFFF4CA6D - 0xFFF4CAAB (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EFF0 (sub_FFF3EFEA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5785E (sub_FFF5785E) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
; ============================================================================

sub_FFF4CA6D:
  ; XREF IN: 0xFFF3EFF0(Code_Near_Call)
  FFF4CA6D  7100DC            add     #-24h, sp, sp
  FFF4CA70  710508            add     #24h+var_1C, sp, r5
  FFF4CA73  A18D              mov.l   r5, 24h+var_8[sp]
  FFF4CA75  710510            add     #24h+var_14, sp, r5
  FFF4CA78  A180              mov.l   sp, 24h+var_C[sp]
  FFF4CA7A  A205              mov.l   r5, 24h+var_4[sp]
  FFF4CA7C  710118            add     #24h+var_C, sp, r1
  FFF4CA7F  05DFAD00          bsr.a   sub_FFF5785E  ; XREF OUT: 0xFFF5785E:sub_FFF5785E
  FFF4CA83  EF02              mov.l   sp, r2
  FFF4CA85  FB12D0D50000      mov.l   #byte_D5D0, r1  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF4CA8B  057FB000          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF4CA8F  710208            add     #24h+var_1C, sp, r2
  FFF4CA92  FB12D7D50000      mov.l   #byte_D5D7, r1  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4CA98  0572B000          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF4CA9C  710210            add     #24h+var_14, sp, r2
  FFF4CA9F  FB12DED50000      mov.l   #byte_D5DE, r1  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF4CAA5  0565B000          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF4CAA9  6709              rtsd    #9
