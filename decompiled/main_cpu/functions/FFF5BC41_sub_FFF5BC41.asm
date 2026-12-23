; ============================================================================
; Function: sub_FFF5BC41
; Address:  0xFFF5BC41 - 0xFFF5BCB1 (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31150 (sub_FFF31101) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57BF7 (sub_FFF57BF7) [Code_Near_Call]
;   -> 0xFFF57C08 (sub_FFF57C08) [Code_Near_Call]
; ============================================================================

sub_FFF5BC41:
  ; XREF IN: 0xFFF31150(Code_Near_Call)
  FFF5BC41  6E69              pushm   r6-r9
  FFF5BC43  EF29              mov.l   r2, r9
  FFF5BC45  FB2260D10000      mov.l   #byte_D160, r2  ; XREF OUT: 0x0000D160:byte_D160
  FFF5BC4B  5B33              movu.b  r3, r3
  FFF5BC4D  FEC325            movu.b  [r3, r2], r5
  FFF5BC50  5B44              movu.b  r4, r4
  FFF5BC52  EF18              mov.l   r1, r8
  FFF5BC54  FB12FCD00000      mov.l   #byte_D0FC, r1  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5BC5A  4B45              add     r4, r5
  FFF5BC5C  FEC517            movu.b  [r5, r1], r7
  FFF5BC5F  FB629AFC0000      mov.l   #byte_FC9A, r6  ; XREF OUT: 0x0000FC9A:byte_FC9A
  FFF5BC65  EF75              mov.l   r7, r5
  FFF5BC67  6365              mul     #6, r5
  FFF5BC69  4B56              add     r5, r6
  FFF5BC6B  EF62              mov.l   r6, r2
  FFF5BC6D  6633              mov.l   #3, r3
  FFF5BC6F  EF81              mov.l   r8, r1
  FFF5BC71  7F8F              smovf
  FFF5BC73  716203            add     #3, r6, r2
  FFF5BC76  6633              mov.l   #3, r3
  FFF5BC78  EF91              mov.l   r9, r1
  FFF5BC7A  7F8F              smovf
  FFF5BC7C  FB12F2FE0000      mov.l   #byte_FEF2, r1  ; XREF OUT: 0x0000FEF2:byte_FEF2
  FFF5BC82  EF72              mov.l   r7, r2
  FFF5BC84  0573BFFF          bsr.a   sub_FFF57BF7  ; XREF OUT: 0xFFF57BF7:sub_FFF57BF7
  FFF5BC88  754553            mov.l   #53h, r5 ; 'S'
  FFF5BC8B  6101              cmp     #0, r1
  FFF5BC8D  2B05              ble.b   loc_FFF5BC92  ; XREF OUT: 0xFFF5BC92:loc_FFF5BC92
  FFF5BC8F  75454E            mov.l   #4Eh, r5 ; 'N'
loc_FFF5BC92:
  ; XREF IN: 0xFFF5BC8D(Code_Near_Jump)
  FFF5BC92  C78503            mov.b   r5, 3[r8]
  FFF5BC95  FB12F2FE0000      mov.l   #byte_FEF2, r1  ; XREF OUT: 0x0000FEF2:byte_FEF2
  FFF5BC9B  EF72              mov.l   r7, r2
  FFF5BC9D  056BBFFF          bsr.a   sub_FFF57C08  ; XREF OUT: 0xFFF57C08:sub_FFF57C08
  FFF5BCA1  754557            mov.l   #57h, r5 ; 'W'
  FFF5BCA4  6101              cmp     #0, r1
  FFF5BCA6  2B05              ble.b   loc_FFF5BCAB  ; XREF OUT: 0xFFF5BCAB:loc_FFF5BCAB
  FFF5BCA8  754545            mov.l   #45h, r5 ; 'E'
loc_FFF5BCAB:
  ; XREF IN: 0xFFF5BCA6(Code_Near_Jump)
  FFF5BCAB  C79503            mov.b   r5, 3[r9]
  FFF5BCAE  3F6904            rtsd    #10h, r6-r9
