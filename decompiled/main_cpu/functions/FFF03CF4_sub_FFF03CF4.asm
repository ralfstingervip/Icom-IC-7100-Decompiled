; ============================================================================
; Function: sub_FFF03CF4
; Address:  0xFFF03CF4 - 0xFFF03D18 (size=36 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF03CE4 (sub_FFF03CE4) [Code_Near_Call]
;   -> 0xFFF03CEC (sub_FFF03CEC) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
;   -> 0xFFF047D4 (sub_FFF047D4) [Code_Near_Jump]
; ============================================================================

sub_FFF03CF4:
  ; XREF IN: 0xFFF7CFAC(Data_Offset)
  FFF03CF4  5B11              movu.b  r1, r1
  FFF03CF6  6101              cmp     #0, r1
  FFF03CF8  201D              beq.b   loc_FFF03D15  ; XREF OUT: 0xFFF03D15:loc_FFF03D15
  FFF03CFA  39EAFF            bsr.w   sub_FFF03CE4  ; XREF OUT: 0xFFF03CE4:sub_FFF03CE4
  FFF03CFD  FB5255D40000      mov.l   #byte_D455, r5  ; XREF OUT: 0x0000D455:byte_D455
  FFF03D03  D351              mov.w   r1, [r5]
  FFF03D05  39E7FF            bsr.w   sub_FFF03CEC  ; XREF OUT: 0xFFF03CEC:sub_FFF03CEC
  FFF03D08  FB5255D40000      mov.l   #byte_D455, r5  ; XREF OUT: 0x0000D455:byte_D455
  FFF03D0E  9059              mov.w   r1, 2[r5]
  FFF03D10  6611              mov.l   #1, r1
  FFF03D12  38EA0A            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
loc_FFF03D15:
  ; XREF IN: 0xFFF03CF8(Code_Near_Jump)
  FFF03D15  38BF0A            bra.w   sub_FFF047D4  ; XREF OUT: 0xFFF047D4:sub_FFF047D4
