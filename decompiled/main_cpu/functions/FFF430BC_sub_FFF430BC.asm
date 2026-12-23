; ============================================================================
; Function: sub_FFF430BC
; Address:  0xFFF430BC - 0xFFF430E1 (size=37 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF6D174 (sub_FFF6D174) [Code_Near_Call]
;   -> 0xFFF6E4E3 (sub_FFF6E4E3) [Code_Near_Call]
;   -> 0xFFF6F593 (sub_FFF6F593) [Code_Near_Call]
;   -> 0xFFF005DC (sub_FFF005DB) [Code_Near_Call]
;   -> 0xFFF430F9 (sub_FFF430F9) [Code_Near_Call]
; ============================================================================

sub_FFF430BC:
  ; XREF IN: 0xFFF430DA(Code_Near_Jump), 0xFFF430DF(Code_Near_Jump)
  FFF430BC  05B8A002          bsr.a   sub_FFF6D174  ; XREF OUT: 0xFFF6D174:sub_FFF6D174
  FFF430C0  EF17              mov.l   r1, r7
  FFF430C2  0521B402          bsr.a   sub_FFF6E4E3  ; XREF OUT: 0xFFF6E4E3:sub_FFF6E4E3
  FFF430C6  EF16              mov.l   r1, r6
  FFF430C8  05CBC402          bsr.a   sub_FFF6F593  ; XREF OUT: 0xFFF6F593:sub_FFF6F593
  FFF430CC  6107              cmp     #0, r7
  FFF430CE  200E              beq.b   loc_FFF430DC  ; XREF OUT: 0xFFF430DC:loc_FFF430DC
  FFF430D0  6106              cmp     #0, r6
  FFF430D2  12                beq.s   loc_FFF430DC  ; XREF OUT: 0xFFF430DC:loc_FFF430DC
  FFF430D3  6101              cmp     #0, r1
  FFF430D5  17                beq.s   loc_FFF430DC  ; XREF OUT: 0xFFF430DC:loc_FFF430DC
  FFF430D6  0506D5FB          bsr.a   loc_FFF005DC  ; XREF OUT: 0xFFF005DC:loc_FFF005DC
  FFF430DA  2EE2              bra.b   sub_FFF430BC  ; XREF OUT: 0xFFF430BC:sub_FFF430BC
loc_FFF430DC:
  ; XREF IN: 0xFFF430CE(Code_Near_Jump), 0xFFF430D2(Code_Near_Jump), 0xFFF430D5(Code_Near_Jump)
  FFF430DC  391D00            bsr.w   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
  FFF430DF  2EDD              bra.b   sub_FFF430BC  ; XREF OUT: 0xFFF430BC:sub_FFF430BC
