; ============================================================================
; Function: sub_FFF6586A
; Address:  0xFFF6586A - 0xFFF6587F (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1CC4C (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF29179 (sub_FFF29139) [Code_Near_Call]
; ============================================================================

sub_FFF6586A:
  ; XREF IN: 0xFFF1CC4C(Code_Near_Call), 0xFFF29179(Code_Near_Call)
  FFF6586A  FB42BC1A0100      mov.l   #byte_11ABC, r4  ; XREF OUT: 0x00011ABC:byte_11ABC
  FFF65870  5845              movu.b  [r4], r5
  FFF65872  6105              cmp     #0, r5
  FFF65874  12                beq.s   loc_FFF6587E  ; XREF OUT: 0xFFF6587E:loc_FFF6587E
  FFF65875  FB42BD1A0100      mov.l   #byte_11ABD, r4  ; XREF OUT: 0x00011ABD:byte_11ABD
  FFF6587B  F84401            mov.b   #1, [r4]
loc_FFF6587E:
  ; XREF IN: 0xFFF65874(Code_Near_Jump)
  FFF6587E  02                rts
