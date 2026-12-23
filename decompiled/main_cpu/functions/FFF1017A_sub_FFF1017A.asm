; ============================================================================
; Function: sub_FFF1017A
; Address:  0xFFF1017A - 0xFFF101CE (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F6EA (sub_FFF0F487) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Jump]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Jump]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF1017A:
  ; XREF IN: 0xFFF0F6EA(Code_Near_Call)
  FFF1017A  66E1              mov.l   #0Eh, r1
  FFF1017C  393A0C            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF1017F  393A0C            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF10182  396C0C            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF10185  6101              cmp     #0, r1
  FFF10187  2046              beq.b   loc_FFF101CD  ; XREF OUT: 0xFFF101CD:loc_FFF101CD
  FFF10189  05AC1B00          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1018D  6101              cmp     #0, r1
  FFF1018F  15                beq.s   loc_FFF10194  ; XREF OUT: 0xFFF10194:loc_FFF10194
  FFF10190  04AB1800          bra.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF10194:
  ; XREF IN: 0xFFF1018F(Code_Near_Jump)
  FFF10194  05A0E702          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF10198  057AE802          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF1019C  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF101A2  F457              btst    #7, [r5].b
  FFF101A4  FCDB52            scgeu.l r5
  FFF101A7  6040              sub     #4, sp
  FFF101A9  C305              mov.b   r5, 4+var_4[sp]
  FFF101AB  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF101B1  5854              movu.b  [r5], r4
  FFF101B3  FB12CFD50000      mov.l   #byte_D5CF, r1  ; XREF OUT: 0x0000D5CF:byte_D5CF
  FFF101B9  754363            mov.l   #63h, r3 ; 'c'
  FFF101BC  6602              mov.l   #0, r2
  FFF101BE  39CDFC            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF101C1  6240              add     #4, sp
  FFF101C3  6101              cmp     #0, r1
  FFF101C5  15                beq.s   loc_FFF101CA  ; XREF OUT: 0xFFF101CA:loc_FFF101CA
  FFF101C6  0432ED02          bra.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
loc_FFF101CA:
  ; XREF IN: 0xFFF101C5(Code_Near_Jump)
  FFF101CA  381BF2            bra.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF101CD:
  ; XREF IN: 0xFFF10187(Code_Near_Jump)
  FFF101CD  02                rts
