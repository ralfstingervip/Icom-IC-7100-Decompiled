; ============================================================================
; Function: sub_FFF2204E
; Address:  0xFFF2204E - 0xFFF2206C (size=30 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF2204E:
  ; XREF IN: 0xFFF7F304(Data_Offset)
  FFF2204E  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF22054  6621              mov.l   #2, r1
  FFF22056  F457              btst    #7, [r5].b
  FFF22058  2113              bne.b   loc_FFF2206B  ; XREF OUT: 0xFFF2206B:loc_FFF2206B
  FFF2205A  754120            mov.l   #20h, r1 ; ' '
  FFF2205D  0590A001          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22061  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF22067  F055              bset    #5, [r5].b
  FFF22069  6611              mov.l   #1, r1
loc_FFF2206B:
  ; XREF IN: 0xFFF22058(Code_Near_Jump)
  FFF2206B  02                rts
