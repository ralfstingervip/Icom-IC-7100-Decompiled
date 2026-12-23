; ============================================================================
; Function: sub_FFF2D617
; Address:  0xFFF2D617 - 0xFFF2D64C (size=53 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2D661 (sub_FFF2D64C) [Code_Near_Call]
;   <- 0xFFF2E584 (sub_FFF38DB3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF2DBDA (sub_FFF2DBDA) [Code_Near_Call]
; ============================================================================

sub_FFF2D617:
  ; XREF IN: 0xFFF2D661(Code_Near_Call), 0xFFF2E584(Code_Near_Call)
  FFF2D617  7EA6              push.l  r6
  FFF2D619  6040              sub     #4, sp
  FFF2D61B  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D621  5855              movu.b  [r5], r5
  FFF2D623  FB62585BF8FF      mov.l   #unk_FFF85B58, r6  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D629  751524            mul     #24h, r5 ; '$'
  FFF2D62C  4B56              add     r5, r6
  FFF2D62E  05061301          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF2D632  05E01301          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF2D636  FB52CBD50000      mov.l   #byte_D5CB, r5  ; XREF OUT: 0x0000D5CB:byte_D5CB
  FFF2D63C  EC55              mov.l   [r5], r5
  FFF2D63E  A8E2              mov.l   8[r6], r2
  FFF2D640  E305              mov.l   r5, 4+var_4[sp]
  FFF2D642  EF01              mov.l   sp, r1
  FFF2D644  6603              mov.l   #0, r3
  FFF2D646  399405            bsr.w   sub_FFF2DBDA  ; XREF OUT: 0xFFF2DBDA:sub_FFF2DBDA
  FFF2D649  3F6602            rtsd    #8, r6-r6
