; ============================================================================
; Function: sub_FFF086D5
; Address:  0xFFF086D5 - 0xFFF0871A (size=69 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F0E6 (sub_FFF1F0E6) [Code_Near_Call]
; ============================================================================

sub_FFF086D5:
  ; XREF IN: 0xFFF7D984(Data_Offset)
  FFF086D5  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF086DB  B0DC              movu.b  3[r5], r4
  FFF086DD  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF086E3  6621              mov.l   #2, r1
  FFF086E5  F55707            btst    #7, 7[r5].b
  FFF086E8  2131              bne.b   loc_FFF08719  ; XREF OUT: 0xFFF08719:loc_FFF08719
  FFF086EA  6114              cmp     #1, r4
  FFF086EC  292D              blt.b   loc_FFF08719  ; XREF OUT: 0xFFF08719:loc_FFF08719
  FFF086EE  6134              cmp     #3, r4
  FFF086F0  2A29              bgt.b   loc_FFF08719  ; XREF OUT: 0xFFF08719:loc_FFF08719
  FFF086F2  6114              cmp     #1, r4
  FFF086F4  201A              beq.b   loc_FFF0870E  ; XREF OUT: 0xFFF0870E:loc_FFF0870E
  FFF086F6  B253              movu.b  8[r5], r3
  FFF086F8  EF35              mov.l   r3, r5
  FFF086FA  64F5              and     #0Fh, r5
  FFF086FC  6175              cmp     #7, r5
  FFF086FE  201B              beq.b   loc_FFF08719  ; XREF OUT: 0xFFF08719:loc_FFF08719
  FFF08700  EF35              mov.l   r3, r5
  FFF08702  64F5              and     #0Fh, r5
  FFF08704  6195              cmp     #9, r5
  FFF08706  2013              beq.b   loc_FFF08719  ; XREF OUT: 0xFFF08719:loc_FFF08719
  FFF08708  64F3              and     #0Fh, r3
  FFF0870A  6183              cmp     #8, r3
  FFF0870C  200D              beq.b   loc_FFF08719  ; XREF OUT: 0xFFF08719:loc_FFF08719
loc_FFF0870E:
  ; XREF IN: 0xFFF086F4(Code_Near_Jump)
  FFF0870E  6014              sub     #1, r4
  FFF08710  5B41              movu.b  r4, r1
  FFF08712  05D46901          bsr.a   sub_FFF1F0E6  ; XREF OUT: 0xFFF1F0E6:sub_FFF1F0E6
  FFF08716  6601              mov.l   #0, r1
  FFF08718  02                rts
loc_FFF08719:
  ; XREF IN: 0xFFF086E8(Code_Near_Jump), 0xFFF086EC(Code_Near_Jump), 0xFFF086F0(Code_Near_Jump), 0xFFF086FE(Code_Near_Jump), 0xFFF08706(Code_Near_Jump), 0xFFF0870C(Code_Near_Jump)
  FFF08719  02                rts
