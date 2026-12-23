; ============================================================================
; Function: sub_FFF1871B
; Address:  0xFFF1871B - 0xFFF1876A (size=79 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4346F (sub_FFF43463) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF43A56 (sub_FFF43A56) [Code_Near_Call]
; ============================================================================

sub_FFF1871B:
  ; XREF IN: 0xFFF4346F(Code_Near_Call)
  FFF1871B  053BB302          bsr.a   sub_FFF43A56  ; XREF OUT: 0xFFF43A56:sub_FFF43A56
  FFF1871F  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF18725  B1C5              movu.b  6[r4], r5
  FFF18727  7543FF            mov.l   #-1, r3
  FFF1872A  6125              cmp     #2, r5
  FFF1872C  2016              beq.b   loc_FFF18742  ; XREF OUT: 0xFFF18742:loc_FFF18742
  FFF1872E  6105              cmp     #0, r5
  FFF18730  2131              bne.b   loc_FFF18761  ; XREF OUT: 0xFFF18761:loc_FFF18761
  FFF18732  6161              cmp     #6, r1
  FFF18734  202D              beq.b   loc_FFF18761  ; XREF OUT: 0xFFF18761:loc_FFF18761
  FFF18736  6171              cmp     #7, r1
  FFF18738  2029              beq.b   loc_FFF18761  ; XREF OUT: 0xFFF18761:loc_FFF18761
  FFF1873A  6191              cmp     #9, r1
  FFF1873C  2025              beq.b   loc_FFF18761  ; XREF OUT: 0xFFF18761:loc_FFF18761
  FFF1873E  6181              cmp     #8, r1
  FFF18740  2021              beq.b   loc_FFF18761  ; XREF OUT: 0xFFF18761:loc_FFF18761
loc_FFF18742:
  ; XREF IN: 0xFFF1872C(Code_Near_Jump)
  FFF18742  FB52ECB10000      mov.l   #byte_B1EC, r5  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF18748  B05C              movu.b  1[r5], r4
  FFF1874A  755466            cmp     #66h, r4 ; 'f'
  FFF1874D  2214              bgeu.b  loc_FFF18761  ; XREF OUT: 0xFFF18761:loc_FFF18761
  FFF1874F  6104              cmp     #0, r4
  FFF18751  1B                bne.s   loc_FFF18754  ; XREF OUT: 0xFFF18754:loc_FFF18754
  FFF18752  6614              mov.l   #1, r4
loc_FFF18754:
  ; XREF IN: 0xFFF18751(Code_Near_Jump)
  FFF18754  7145FF            add     #-1, r4, r5
  FFF18757  7615FF00          mul     #0FFh, r5
  FFF1875B  FD749565          divu    #65h, r5 ; 'e'
  FFF1875F  EF53              mov.l   r5, r3
loc_FFF18761:
  ; XREF IN: 0xFFF18730(Code_Near_Jump), 0xFFF18734(Code_Near_Jump), 0xFFF18738(Code_Near_Jump), 0xFFF1873C(Code_Near_Jump), 0xFFF18740(Code_Near_Jump), 0xFFF1874D(Code_Near_Jump)
  FFF18761  FB52BDD50000      mov.l   #byte_D5BD, r5  ; XREF OUT: 0x0000D5BD:byte_D5BD
  FFF18767  C353              mov.b   r3, [r5]
  FFF18769  02                rts
