; ============================================================================
; Function: sub_FFF61071
; Address:  0xFFF61071 - 0xFFF6109D (size=44 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF78653 (sub_FFF78653) [Code_Near_Call]
; ============================================================================

sub_FFF61071:
  ; XREF IN: 0xFFF87708(Data_Offset)
  FFF61071  FBF2A4170000      mov.l   #byte_17A4, r15  ; XREF OUT: 0x000017A4:byte_17A4
  FFF61077  ECF5              mov.l   [r15], r5
  FFF61079  6604              mov.l   #0, r4
  FFF6107B  6115              cmp     #1, r5
  FFF6107D  10                beq.s   loc_FFF61085  ; XREF OUT: 0xFFF61085:loc_FFF61085
  FFF6107E  7505FF            cmp     #-1, r5
  FFF61081  2010              beq.b   loc_FFF61091  ; XREF OUT: 0xFFF61091:loc_FFF61091
  FFF61083  2E17              bra.b   loc_FFF6109A  ; XREF OUT: 0xFFF6109A:loc_FFF6109A
loc_FFF61085:
  ; XREF IN: 0xFFF6107D(Code_Near_Jump)
  FFF61085  A902              mov.l   arg_C[sp], r2
  FFF61087  A889              mov.l   arg_8[sp], r1
  FFF61089  05CA7501          bsr.a   sub_FFF78653  ; XREF OUT: 0xFFF78653:sub_FFF78653
  FFF6108D  711400            add     #0, r1, r4
  FFF61090  1A                bne.s   loc_FFF6109A  ; XREF OUT: 0xFFF6109A:loc_FFF6109A
loc_FFF61091:
  ; XREF IN: 0xFFF61081(Code_Near_Jump)
  FFF61091  FBF2A4170000      mov.l   #byte_17A4, r15  ; XREF OUT: 0x000017A4:byte_17A4
  FFF61097  F8F600            mov.l   #0, [r15]
loc_FFF6109A:
  ; XREF IN: 0xFFF61083(Code_Near_Jump), 0xFFF61090(Code_Near_Jump)
  FFF6109A  EF41              mov.l   r4, r1
  FFF6109C  02                rts
