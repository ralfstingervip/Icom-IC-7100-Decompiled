; ============================================================================
; Function: sub_FFF6583C
; Address:  0xFFF6583C - 0xFFF65851 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF29175 (sub_FFF29139) [Code_Near_Call]
; ============================================================================

sub_FFF6583C:
  ; XREF IN: 0xFFF29175(Code_Near_Call)
  FFF6583C  FB42291A0100      mov.l   #byte_11A29, r4  ; XREF OUT: 0x00011A29:byte_11A29
  FFF65842  5845              movu.b  [r4], r5
  FFF65844  6105              cmp     #0, r5
  FFF65846  12                beq.s   loc_FFF65850  ; XREF OUT: 0xFFF65850:loc_FFF65850
  FFF65847  FB42BC1A0100      mov.l   #byte_11ABC, r4  ; XREF OUT: 0x00011ABC:byte_11ABC
  FFF6584D  F84401            mov.b   #1, [r4]
loc_FFF65850:
  ; XREF IN: 0xFFF65846(Code_Near_Jump)
  FFF65850  02                rts
