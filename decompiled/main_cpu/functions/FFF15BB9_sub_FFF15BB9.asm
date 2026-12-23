; ============================================================================
; Function: sub_FFF15BB9
; Address:  0xFFF15BB9 - 0xFFF15BD4 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23E9B (sub_FFF23E4F) [Code_Near_Call]
; ============================================================================

sub_FFF15BB9:
  ; XREF IN: 0xFFF23E9B(Code_Near_Call)
  FFF15BB9  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF15BBF  5945A3            movu.b  0A3h[r4], r5
  FFF15BC2  6611              mov.l   #1, r1
  FFF15BC4  61A5              cmp     #0Ah, r5
  FFF15BC6  280B              bge.b   loc_FFF15BD1  ; XREF OUT: 0xFFF15BD1:loc_FFF15BD1
  FFF15BC8  6195              cmp     #9, r5
  FFF15BCA  19                bne.s   loc_FFF15BD3  ; XREF OUT: 0xFFF15BD3:loc_FFF15BD3
  FFF15BCB  5945A6            movu.b  0A6h[r4], r5
  FFF15BCE  6105              cmp     #0, r5
  FFF15BD0  13                beq.s   loc_FFF15BD3  ; XREF OUT: 0xFFF15BD3:loc_FFF15BD3
loc_FFF15BD1:
  ; XREF IN: 0xFFF15BC6(Code_Near_Jump)
  FFF15BD1  6601              mov.l   #0, r1
loc_FFF15BD3:
  ; XREF IN: 0xFFF15BCA(Code_Near_Jump), 0xFFF15BD0(Code_Near_Jump)
  FFF15BD3  02                rts
