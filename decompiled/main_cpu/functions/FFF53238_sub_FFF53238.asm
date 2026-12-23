; ============================================================================
; Function: sub_FFF53238
; Address:  0xFFF53238 - 0xFFF5329A (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E56 (sub_FFF28C7C) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF53466 (sub_FFF53466) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF3B604 (sub_FFF3B604) [Code_Near_Call]
;   -> 0xFFF53500 (sub_FFF53500) [Code_Near_Call]
;   -> 0xFFF53473 (sub_FFF53473) [Code_Near_Call]
;   -> 0xFFF533BF (sub_FFF533BF) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF53238:
  ; XREF IN: 0xFFF28E56(Code_Near_Call)
  FFF53238  7EA6              push.l  r6
  FFF5323A  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF53240  F55788            btst    #7, 88h[r5].b
  FFF53243  2054              beq.b   loc_FFF53297  ; XREF OUT: 0xFFF53297:loc_FFF53297
  FFF53245  FB6262EB0000      mov.l   #byte_EB62, r6  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF5324B  5861              movu.b  [r6], r1
  FFF5324D  391902            bsr.w   sub_FFF53466  ; XREF OUT: 0xFFF53466:sub_FFF53466
  FFF53250  6101              cmp     #0, r1
  FFF53252  2145              bne.b   loc_FFF53297  ; XREF OUT: 0xFFF53297:loc_FFF53297
  FFF53254  056CDCFB          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF53258  6151              cmp     #5, r1
  FFF5325A  1D                bne.s   loc_FFF5325F  ; XREF OUT: 0xFFF5325F:loc_FFF5325F
  FFF5325B  05F3DDFB          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
loc_FFF5325F:
  ; XREF IN: 0xFFF5325A(Code_Near_Jump)
  FFF5325F  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF53265  FB42A8360000      mov.l   #byte_36A8, r4  ; XREF OUT: 0x000036A8:byte_36A8
  FFF5326B  F15F88            bclr    #7, 88h[r5].b
  FFF5326E  5845              movu.b  [r4], r5
  FFF53270  755529            cmp     #29h, r5 ; ')'
  FFF53273  1D                bne.s   loc_FFF53278  ; XREF OUT: 0xFFF53278:loc_FFF53278
  FFF53274  059083FE          bsr.a   sub_FFF3B604  ; XREF OUT: 0xFFF3B604:sub_FFF3B604
loc_FFF53278:
  ; XREF IN: 0xFFF53273(Code_Near_Jump)
  FFF53278  596186            movu.b  86h[r6], r1
  FFF5327B  398502            bsr.w   sub_FFF53500  ; XREF OUT: 0xFFF53500:sub_FFF53500
  FFF5327E  596285            movu.b  85h[r6], r2
  FFF53281  FB1263EB0000      mov.l   #byte_EB63, r1  ; XREF OUT: 0x0000EB63:byte_EB63
  FFF53287  39EC01            bsr.w   sub_FFF53473  ; XREF OUT: 0xFFF53473:sub_FFF53473
  FFF5328A  393501            bsr.w   sub_FFF533BF  ; XREF OUT: 0xFFF533BF:sub_FFF533BF
  FFF5328D  6601              mov.l   #0, r1
  FFF5328F  05CA54FD          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF53293  0575ABFF          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF53297:
  ; XREF IN: 0xFFF53243(Code_Near_Jump), 0xFFF53252(Code_Near_Jump)
  FFF53297  3F6601            rtsd    #4, r6-r6
