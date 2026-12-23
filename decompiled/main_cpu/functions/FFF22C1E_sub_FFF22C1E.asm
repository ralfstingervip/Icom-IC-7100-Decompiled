; ============================================================================
; Function: sub_FFF22C1E
; Address:  0xFFF22C1E - 0xFFF22C37 (size=25 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22C1E:
  ; XREF IN: 0xFFF22C0B(Data_Offset)
  FFF22C1E  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF22C24  594522            movu.b  22h[r4], r5
  FFF22C27  754110            mov.l   #10h, r1
  FFF22C2A  6105              cmp     #0, r5
  FFF22C2C  14                beq.s   loc_FFF22C30  ; XREF OUT: 0xFFF22C30:loc_FFF22C30
  FFF22C2D  754111            mov.l   #11h, r1
loc_FFF22C30:
  ; XREF IN: 0xFFF22C2C(Code_Near_Jump)
  FFF22C30  05BD9401          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22C34  6601              mov.l   #0, r1
  FFF22C36  02                rts
