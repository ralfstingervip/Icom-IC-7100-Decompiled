; ============================================================================
; Function: sub_FFF58DB5
; Address:  0xFFF58DB5 - 0xFFF58DD4 (size=31 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF58D9A (sub_FFF58D9A) [Code_Near_Call]
; ============================================================================

sub_FFF58DB5:
  FFF58DB5  5F11              movu.w  r1, r1
  FFF58DB7  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF58DBD  6C11              shll    #1, r1
  FFF58DBF  4B14              add     r1, r4
  FFF58DC1  B849              movu.w  2[r4], r1
  FFF58DC3  FB36FF            mov.l   #-1, r3
  FFF58DC6  76018403          cmp     #384h, r1
  FFF58DCA  2207              bgeu.b  loc_FFF58DD1  ; XREF OUT: 0xFFF58DD1:loc_FFF58DD1
  FFF58DCC  39CEFF            bsr.w   sub_FFF58D9A  ; XREF OUT: 0xFFF58D9A:sub_FFF58D9A
  FFF58DCF  EF13              mov.l   r1, r3
loc_FFF58DD1:
  ; XREF IN: 0xFFF58DCA(Code_Near_Jump)
  FFF58DD1  EF31              mov.l   r3, r1
  FFF58DD3  02                rts
