; ============================================================================
; Function: sub_FFF0FF68
; Address:  0xFFF0FF68 - 0xFFF0FFB8 (size=80 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0FFC3 (sub_FFF0FFB8) [Code_Near_Jump]
;   <- 0xFFF0FFD8 (sub_FFF0FFC5) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF0FF68:
  ; XREF IN: 0xFFF0FFC3(Code_Near_Jump), 0xFFF0FFD8(Code_Near_Jump)
  FFF0FF68  6E68              pushm   r6-r8
  FFF0FF6A  EF18              mov.l   r1, r8
  FFF0FF6C  6611              mov.l   #1, r1
  FFF0FF6E  EF27              mov.l   r2, r7
  FFF0FF70  EF36              mov.l   r3, r6
  FFF0FF72  39440E            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FF75  39440E            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FF78  39760E            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FF7B  6101              cmp     #0, r1
  FFF0FF7D  2038              beq.b   loc_FFF0FFB5  ; XREF OUT: 0xFFF0FFB5:loc_FFF0FFB5
  FFF0FF7F  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FF85  F457              btst    #7, [r5].b
  FFF0FF87  FCDB52            scgeu.l r5
  FFF0FF8A  6040              sub     #4, sp
  FFF0FF8C  C305              mov.b   r5, 4+var_4[sp]
  FFF0FF8E  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF0FF94  5854              movu.b  [r5], r4
  FFF0FF96  EF81              mov.l   r8, r1
  FFF0FF98  5B72              movu.b  r7, r2
  FFF0FF9A  5B63              movu.b  r6, r3
  FFF0FF9C  39EFFE            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF0FF9F  6240              add     #4, sp
  FFF0FFA1  6101              cmp     #0, r1
  FFF0FFA3  200F              beq.b   loc_FFF0FFB2  ; XREF OUT: 0xFFF0FFB2:loc_FFF0FFB2
  FFF0FFA5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0FFAB  F056              bset    #6, [r5].b
  FFF0FFAD  F054              bset    #4, [r5].b
  FFF0FFAF  3F6803            rtsd    #0Ch, r6-r8
loc_FFF0FFB2:
  ; XREF IN: 0xFFF0FFA3(Code_Near_Jump)
  FFF0FFB2  3933F4            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0FFB5:
  ; XREF IN: 0xFFF0FF7D(Code_Near_Jump)
  FFF0FFB5  3F6803            rtsd    #0Ch, r6-r8
