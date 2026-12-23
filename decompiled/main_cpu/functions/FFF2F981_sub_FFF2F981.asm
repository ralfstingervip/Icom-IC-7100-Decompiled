; ============================================================================
; Function: sub_FFF2F981
; Address:  0xFFF2F981 - 0xFFF2F9C5 (size=68 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF302BC (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF304B2 (sub_FFF30325) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF2F981:
  ; XREF IN: 0xFFF302BC(Code_Near_Call), 0xFFF304B2(Code_Near_Call)
  FFF2F981  6E68              pushm   r6-r8
  FFF2F983  FB82D1340000      mov.l   #byte_34D1, r8  ; XREF OUT: 0x000034D1:byte_34D1
  FFF2F989  EF27              mov.l   r2, r7
  FFF2F98B  EF82              mov.l   r8, r2
  FFF2F98D  6613              mov.l   #1, r3
  FFF2F98F  EF16              mov.l   r1, r6
  FFF2F991  0541B3FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF2F995  5865              movu.b  [r6], r5
  FFF2F997  755530            cmp     #30h, r5 ; '0'
  FFF2F99A  1C                bne.s   loc_FFF2F99E  ; XREF OUT: 0xFFF2F99E:loc_FFF2F99E
  FFF2F99B  F86420            mov.b   #20h, [r6] ; ' '
loc_FFF2F99E:
  ; XREF IN: 0xFFF2F99A(Code_Near_Jump)
  FFF2F99E  3C623A            mov.b   #3Ah, 2[r6] ; ':'
  FFF2F9A1  718201            add     #1, r8, r2
  FFF2F9A4  716103            add     #3, r6, r1
  FFF2F9A7  6613              mov.l   #1, r3
  FFF2F9A9  5B77              movu.b  r7, r7
  FFF2F9AB  0527B3FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF2F9AF  6107              cmp     #0, r7
  FFF2F9B1  2011              beq.b   loc_FFF2F9C2  ; XREF OUT: 0xFFF2F9C2:loc_FFF2F9C2
  FFF2F9B3  3C653A            mov.b   #3Ah, 5[r6] ; ':'
  FFF2F9B6  718202            add     #2, r8, r2
  FFF2F9B9  716106            add     #6, r6, r1
  FFF2F9BC  6613              mov.l   #1, r3
  FFF2F9BE  0514B3FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
loc_FFF2F9C2:
  ; XREF IN: 0xFFF2F9B1(Code_Near_Jump)
  FFF2F9C2  3F6803            rtsd    #0Ch, r6-r8
