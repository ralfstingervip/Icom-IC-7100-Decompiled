; ============================================================================
; Function: sub_FFF559E7
; Address:  0xFFF559E7 - 0xFFF55A13 (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF317BB (sub_FFF316AD) [Code_Near_Call]
;   <- 0xFFF55BCC (sub_FFF55B61) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF323C2 (sub_FFF323C2) [Code_Near_Call]
;   -> 0xFFF325E7 (sub_FFF325E7) [Code_Near_Call]
;   -> 0xFFF32403 (sub_FFF32403) [Code_Near_Call]
; ============================================================================

sub_FFF559E7:
  ; XREF IN: 0xFFF317BB(Code_Near_Call), 0xFFF55BCC(Code_Near_Call)
  FFF559E7  7EA6              push.l  r6
  FFF559E9  60C0              sub     #0Ch, sp
  FFF559EB  EF16              mov.l   r1, r6
  FFF559ED  EF01              mov.l   sp, r1
  FFF559EF  05D3C9FD          bsr.a   sub_FFF323C2  ; XREF OUT: 0xFFF323C2:sub_FFF323C2
  FFF559F3  EF04              mov.l   sp, r4
  FFF559F5  710308            add     #0Ch+var_4, sp, r3
  FFF559F8  66A2              mov.l   #0Ah, r2
  FFF559FA  EF61              mov.l   r6, r1
  FFF559FC  05EBCBFD          bsr.a   sub_FFF325E7  ; XREF OUT: 0xFFF325E7:sub_FFF325E7
  FFF55A00  3C6A20            mov.b   #20h, 0Ah[r6] ; ' '
  FFF55A03  EF03              mov.l   sp, r3
  FFF55A05  71610B            add     #0Bh, r6, r1
  FFF55A08  6614              mov.l   #1, r4
  FFF55A0A  6682              mov.l   #8, r2
  FFF55A0C  05F7C9FD          bsr.a   sub_FFF32403  ; XREF OUT: 0xFFF32403:sub_FFF32403
  FFF55A10  3F6604            rtsd    #10h, r6-r6
