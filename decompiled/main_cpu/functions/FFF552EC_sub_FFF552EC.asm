; ============================================================================
; Function: sub_FFF552EC
; Address:  0xFFF552EC - 0xFFF55329 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55751 (sub_FFF5573B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Jump]
; ============================================================================

sub_FFF552EC:
  ; XREF IN: 0xFFF55751(Code_Near_Call)
  FFF552EC  7EA6              push.l  r6
  FFF552EE  FB2209F20000      mov.l   #byte_F209, r2  ; XREF OUT: 0x0000F209:byte_F209
  FFF552F4  5823              movu.b  [r2], r3
  FFF552F6  FB621AF20000      mov.l   #byte_F21A, r6  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF552FC  456301            cmp     1[r6], r3
  FFF552FF  2013              beq.b   loc_FFF55312  ; XREF OUT: 0xFFF55312:loc_FFF55312
  FFF55301  EF31              mov.l   r3, r1
  FFF55303  056D6800          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF55307  FB2209F20000      mov.l   #byte_F209, r2  ; XREF OUT: 0x0000F209:byte_F209
  FFF5530D  5823              movu.b  [r2], r3
  FFF5530F  6011              sub     #1, r1
  FFF55311  0B                bra.s   loc_FFF55314  ; XREF OUT: 0xFFF55314:loc_FFF55314
loc_FFF55312:
  ; XREF IN: 0xFFF552FF(Code_Near_Jump)
  FFF55312  B0E1              movu.b  2[r6], r1
loc_FFF55314:
  ; XREF IN: 0xFFF55311(Code_Near_Jump)
  FFF55314  80E1              mov.b   r1, 2[r6]
  FFF55316  806B              mov.b   r3, 1[r6]
  FFF55318  EF31              mov.l   r3, r1
  FFF5531A  05566800          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF5531E  8161              mov.b   r1, 4[r6]
  FFF55320  75417B            mov.l   #7Bh, r1 ; '{'
  FFF55323  7EB6              pop     r6
  FFF55325  04DB6FFE          bra.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
