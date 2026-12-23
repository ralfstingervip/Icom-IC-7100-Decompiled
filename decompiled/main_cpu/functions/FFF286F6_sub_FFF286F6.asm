; ============================================================================
; Function: sub_FFF286F6
; Address:  0xFFF286F6 - 0xFFF2871C (size=38 bytes, chunks=1)
; ============================================================================

sub_FFF286F6:
  FFF286F6  FB527EDB0000      mov.l   #byte_DB7E, r5  ; XREF OUT: 0x0000DB7E:byte_DB7E
  FFF286FC  3CEF02            mov.b   #2, 1Fh[r6]
  FFF286FF  F9646201          mov.b   #1, 62h[r6]
  FFF28703  FB223EC0F9FF      mov.l   #(aAutoRepeaterSe+14Ah), r2; "Digital Carrier sense OFF              "...  ; XREF OUT: 0xFFF9C03E
  FFF28709  F452              btst    #2, [r5].b
  FFF2870B  17                beq.s   loc_FFF28712  ; XREF OUT: 0xFFF28712:loc_FFF28712
  FFF2870C  FB22FCBFF9FF      mov.l   #(aAutoRepeaterSe+108h), r2; "Digital Carrier sense ON               "...  ; XREF OUT: 0xFFF9BFFC
loc_FFF28712:
  ; XREF IN: 0xFFF2870B(Code_Near_Jump)
  FFF28712  EF71              mov.l   r7, r1
  FFF28714  754342            mov.l   #42h, r3 ; 'B'
  FFF28717  7F8F              smovf
  FFF28719  3F6702            rtsd    #8, r6-r7
