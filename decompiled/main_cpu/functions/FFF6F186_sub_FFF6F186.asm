; ============================================================================
; Function: sub_FFF6F186
; Address:  0xFFF6F186 - 0xFFF6F1A8 (size=34 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF6EDFF (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EE35 (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EE68 (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EEDC (sub_FFF6ED05) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
; ============================================================================

sub_FFF6F186:
  ; XREF IN: 0xFFF6EDFF(Code_Near_Call), 0xFFF6EE35(Code_Near_Call), 0xFFF6EE68(Code_Near_Call), 0xFFF6EEDC(Code_Near_Call)
  FFF6F186  FB42B1D50000      mov.l   #byte_D5B1, r4  ; XREF OUT: 0x0000D5B1:byte_D5B1
  FFF6F18C  5845              movu.b  [r4], r5
  FFF6F18E  6105              cmp     #0, r5
  FFF6F190  2012              beq.b   loc_FFF6F1A2  ; XREF OUT: 0xFFF6F1A2:loc_FFF6F1A2
  FFF6F192  6611              mov.l   #1, r1
  FFF6F194  059646FD          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF6F198  6101              cmp     #0, r1
  FFF6F19A  18                bne.s   loc_FFF6F1A2  ; XREF OUT: 0xFFF6F1A2:loc_FFF6F1A2
  FFF6F19B  053B7CFC          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF6F19F  6101              cmp     #0, r1
  FFF6F1A1  14                beq.s   loc_FFF6F1A5  ; XREF OUT: 0xFFF6F1A5:loc_FFF6F1A5
loc_FFF6F1A2:
  ; XREF IN: 0xFFF6F190(Code_Near_Jump), 0xFFF6F19A(Code_Near_Jump)
  FFF6F1A2  6601              mov.l   #0, r1
  FFF6F1A4  02                rts
loc_FFF6F1A5:
  ; XREF IN: 0xFFF6F1A1(Code_Near_Jump)
  FFF6F1A5  6611              mov.l   #1, r1
  FFF6F1A7  02                rts
