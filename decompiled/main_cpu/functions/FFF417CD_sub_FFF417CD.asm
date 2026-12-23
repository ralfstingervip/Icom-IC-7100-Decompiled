; ============================================================================
; Function: sub_FFF417CD
; Address:  0xFFF417CD - 0xFFF4184B (size=126 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BCEC (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF41DFC (sub_FFF41DFC) [Code_Near_Call]
;   -> 0xFFF41EC1 (sub_FFF41EC1) [Code_Near_Call]
; ============================================================================

sub_FFF417CD:
  ; XREF IN: 0xFFF1BCEC(Code_Near_Call)
  FFF417CD  6040              sub     #4, sp
  FFF417CF  6605              mov.l   #0, r5
  FFF417D1  FB427ADA0000      mov.l   #byte_DA7A, r4  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF417D7  D345              mov.w   r5, [r4]
  FFF417D9  FB427EDA0000      mov.l   #byte_DA7E, r4  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF417DF  D345              mov.w   r5, [r4]
  FFF417E1  FB4280DA0000      mov.l   #byte_DA80, r4  ; XREF OUT: 0x0000DA80:byte_DA80
  FFF417E7  D345              mov.w   r5, [r4]
  FFF417E9  FB4282DA0000      mov.l   #byte_DA82, r4  ; XREF OUT: 0x0000DA82:byte_DA82
  FFF417EF  D345              mov.w   r5, [r4]
  FFF417F1  FB427CDA0000      mov.l   #byte_DA7C, r4  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF417F7  C305              mov.b   r5, 4+var_4[sp]
  FFF417F9  D345              mov.w   r5, [r4]
  FFF417FB  FB428EDA0000      mov.l   #byte_DA8E, r4  ; XREF OUT: 0x0000DA8E:byte_DA8E
  FFF41801  F006              bset    #6, [sp].b
  FFF41803  D345              mov.w   r5, [r4]
  FFF41805  FB4284DA0000      mov.l   #byte_DA84, r4  ; XREF OUT: 0x0000DA84:byte_DA84
  FFF4180B  C345              mov.b   r5, [r4]
  FFF4180D  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF41813  C005              mov.b   4+var_4[sp], [r5]
  FFF41815  39E705            bsr.w   sub_FFF41DFC  ; XREF OUT: 0xFFF41DFC:sub_FFF41DFC
  FFF41818  39A906            bsr.w   sub_FFF41EC1  ; XREF OUT: 0xFFF41EC1:sub_FFF41EC1
  FFF4181B  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF41821  F058              bclr    #0, [r5].b
  FFF41823  FB4287DA0000      mov.l   #byte_DA87, r4  ; XREF OUT: 0x0000DA87:byte_DA87
  FFF41829  F84500            mov.w   #0, [r4]
  FFF4182C  F059              bclr    #1, [r5].b
  FFF4182E  6605              mov.l   #0, r5
  FFF41830  FB428DDA0000      mov.l   #byte_DA8D, r4  ; XREF OUT: 0x0000DA8D:byte_DA8D
  FFF41836  C345              mov.b   r5, [r4]
  FFF41838  FB4215DA0000      mov.l   #byte_DA15, r4  ; XREF OUT: 0x0000DA15:byte_DA15
  FFF4183E  C345              mov.b   r5, [r4]
  FFF41840  FB4291DA0000      mov.l   #byte_DA91, r4  ; XREF OUT: 0x0000DA91:byte_DA91
  FFF41846  F84401            mov.b   #1, [r4]
  FFF41849  6701              rtsd    #1
