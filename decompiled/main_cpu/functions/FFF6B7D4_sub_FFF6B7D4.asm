; ============================================================================
; Function: sub_FFF6B7D4
; Address:  0xFFF6B7D4 - 0xFFF6B843 (size=111 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38EDF (sub_FFF38ED3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF61D24 (sub_FFF61D24) [Code_Near_Call]
;   -> 0xFFF6B8AC (sub_FFF6B8AC) [Code_Near_Call]
;   -> 0xFFF6B843 (sub_FFF6B843) [Code_Near_Call]
; ============================================================================

sub_FFF6B7D4:
  ; XREF IN: 0xFFF38EDF(Code_Near_Call)
  FFF6B7D4  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6B7DA  B94D              movu.w  0Ah[r4], r5
  FFF6B7DC  755536            cmp     #36h, r5 ; '6'
  FFF6B7DF  2112              bne.b   loc_FFF6B7F1  ; XREF OUT: 0xFFF6B7F1:loc_FFF6B7F1
  FFF6B7E1  FB120C1B0000      mov.l   #byte_1B0C, r1  ; XREF OUT: 0x00001B0C:byte_1B0C
  FFF6B7E7  053D65FF          bsr.a   sub_FFF61D24  ; XREF OUT: 0xFFF61D24:sub_FFF61D24
  FFF6B7EB  6101              cmp     #0, r1
  FFF6B7ED  2146              bne.b   loc_FFF6B833  ; XREF OUT: 0xFFF6B833:loc_FFF6B833
  FFF6B7EF  2E37              bra.b   loc_FFF6B826  ; XREF OUT: 0xFFF6B826:loc_FFF6B826
loc_FFF6B7F1:
  ; XREF IN: 0xFFF6B7DF(Code_Near_Jump)
  FFF6B7F1  755535            cmp     #35h, r5 ; '5'
  FFF6B7F4  2132              bne.b   loc_FFF6B826  ; XREF OUT: 0xFFF6B826:loc_FFF6B826
  FFF6B7F6  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6B7FC  B8D4              movu.w  4[r5], r4
  FFF6B7FE  FB3200230000      mov.l   #byte_2300, r3  ; XREF OUT: 0x00002300:byte_2300
  FFF6B804  EF45              mov.l   r4, r5
  FFF6B806  FD748504          div     #4, r5
  FFF6B80A  6345              mul     #4, r5
  FFF6B80C  4354              sub     r5, r4
  FFF6B80E  5B44              movu.b  r4, r4
  FFF6B810  76149400          mul     #94h, r4
  FFF6B814  4B43              add     r4, r3
  FFF6B816  F53790            btst    #7, 90h[r3].b
  FFF6B819  200D              beq.b   loc_FFF6B826  ; XREF OUT: 0xFFF6B826:loc_FFF6B826
  FFF6B81B  713102            add     #2, r3, r1
  FFF6B81E  050665FF          bsr.a   sub_FFF61D24  ; XREF OUT: 0xFFF61D24:sub_FFF61D24
  FFF6B822  6111              cmp     #1, r1
  FFF6B824  200F              beq.b   loc_FFF6B833  ; XREF OUT: 0xFFF6B833:loc_FFF6B833
loc_FFF6B826:
  ; XREF IN: 0xFFF6B7EF(Code_Near_Jump), 0xFFF6B7F4(Code_Near_Jump), 0xFFF6B819(Code_Near_Jump)
  FFF6B826  398600            bsr.w   sub_FFF6B8AC  ; XREF OUT: 0xFFF6B8AC:sub_FFF6B8AC
  FFF6B829  FB427BAF0000      mov.l   #byte_AF7B, r4  ; XREF OUT: 0x0000AF7B:byte_AF7B
  FFF6B82F  F84400            mov.b   #0, [r4]
  FFF6B832  02                rts
loc_FFF6B833:
  ; XREF IN: 0xFFF6B7ED(Code_Near_Jump), 0xFFF6B824(Code_Near_Jump)
  FFF6B833  391000            bsr.w   sub_FFF6B843  ; XREF OUT: 0xFFF6B843:sub_FFF6B843
  FFF6B836  397600            bsr.w   sub_FFF6B8AC  ; XREF OUT: 0xFFF6B8AC:sub_FFF6B8AC
  FFF6B839  FB427BAF0000      mov.l   #byte_AF7B, r4  ; XREF OUT: 0x0000AF7B:byte_AF7B
  FFF6B83F  F84404            mov.b   #4, [r4]
  FFF6B842  02                rts
