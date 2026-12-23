; ============================================================================
; Function: sub_FFF157F5
; Address:  0xFFF157F5 - 0xFFF15877 (size=130 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF15641 (sub_FFF15617) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1731D (sub_FFF1731D) [Code_Near_Call]
; ============================================================================

sub_FFF157F5:
  ; XREF IN: 0xFFF15641(Code_Near_Call)
  FFF157F5  6E69              pushm   r6-r9
  FFF157F7  FB4243ADF9FF      mov.l   #unk_FFF9AD43, r4  ; XREF OUT: 0xFFF9AD43:unk_FFF9AD43
  FFF157FD  5B33              movu.b  r3, r3
  FFF157FF  FEC345            movu.b  [r3, r4], r5
  FFF15802  FB9250050000      mov.l   #byte_550, r9  ; XREF OUT: 0x00000550:byte_550
  FFF15808  FB8254050000      mov.l   #byte_554, r8  ; XREF OUT: 0x00000554:byte_554
  FFF1580E  EF16              mov.l   r1, r6
  FFF15810  5B27              movu.b  r2, r7
  FFF15812  C795A1            mov.b   r5, 0A1h[r9]
  FFF15815  F994A700          mov.b   #0, 0A7h[r9]
  FFF15819  C795A8            mov.b   r5, 0A8h[r9]
  FFF1581C  C79397            mov.b   r3, 97h[r9]
  FFF1581F  E391              mov.l   r1, [r9]
  FFF15821  EF81              mov.l   r8, r1
  FFF15823  754346            mov.l   #46h, r3 ; 'F'
  FFF15826  754220            mov.l   #20h, r2 ; ' '
  FFF15829  7F88              sstr.b
  FFF1582B  EF81              mov.l   r8, r1
  FFF1582D  599597            movu.b  97h[r9], r5
  FFF15830  6165              cmp     #6, r5
  FFF15832  19                bne.s   loc_FFF1583B  ; XREF OUT: 0xFFF1583B:loc_FFF1583B
  FFF15833  EF62              mov.l   r6, r2
  FFF15835  EF73              mov.l   r7, r3
  FFF15837  39E61A            bsr.w   sub_FFF1731D  ; XREF OUT: 0xFFF1731D:sub_FFF1731D
  FFF1583A  0F                bra.s   loc_FFF15841  ; XREF OUT: 0xFFF15841:loc_FFF15841
loc_FFF1583B:
  ; XREF IN: 0xFFF15832(Code_Near_Jump)
  FFF1583B  EF73              mov.l   r7, r3
  FFF1583D  EF62              mov.l   r6, r2
  FFF1583F  7F8F              smovf
loc_FFF15841:
  ; XREF IN: 0xFFF1583A(Code_Near_Jump)
  FFF15841  FB129A050000      mov.l   #byte_59A, r1  ; XREF OUT: 0x0000059A:byte_59A
  FFF15847  EF82              mov.l   r8, r2
  FFF15849  754346            mov.l   #46h, r3 ; 'F'
  FFF1584C  7F8F              smovf
  FFF1584E  6605              mov.l   #0, r5
  FFF15850  E79526            mov.l   r5, 98h[r9]
  FFF15853  C795A0            mov.b   r5, 0A0h[r9]
  FFF15856  C795A9            mov.b   r5, 0A9h[r9]
  FFF15859  E79527            mov.l   r5, 9Ch[r9]
  FFF1585C  C795A5            mov.b   r5, 0A5h[r9]
  FFF1585F  C79595            mov.b   r5, 95h[r9]
  FFF15862  C79596            mov.b   r5, 96h[r9]
  FFF15865  C795A6            mov.b   r5, 0A6h[r9]
  FFF15868  C795FD            mov.b   r5, 0FDh[r9]
  FFF1586B  C795FE            mov.b   r5, 0FEh[r9]
  FFF1586E  E79824            mov.l   r8, 90h[r9]
  FFF15871  C79794            mov.b   r7, 94h[r9]
  FFF15874  3F6904            rtsd    #10h, r6-r9
