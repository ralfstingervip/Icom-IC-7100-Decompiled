; ============================================================================
; Function: sub_FFF66A54
; Address:  0xFFF66A54 - 0xFFF66A94 (size=64 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF66FDE (sub_FFF66F6B) [Code_Near_Call]
;   <- 0xFFF6709B (sub_FFF66F6B) [Code_Near_Call]
; ============================================================================

sub_FFF66A54:
  ; XREF IN: 0xFFF66FDE(Code_Near_Call), 0xFFF6709B(Code_Near_Call)
  FFF66A54  7EA6              push.l  r6
  FFF66A56  FB6226EE0307      mov.l   #703EE26h, r6
  FFF66A5C  5C65              movu.w  [r6], r5
  FFF66A5E  5F22              movu.w  r2, r2
  FFF66A60  EF5F              mov.l   r5, r15
  FFF66A62  5B11              movu.b  r1, r1
  FFF66A64  FB32BBEB0107      mov.l   #701EBBBh, r3
loc_FFF66A6A:
  ; XREF IN: 0xFFF66A87(Code_Near_Jump), 0xFFF66A8D(Code_Near_Jump)
  FFF66A6A  4725              cmp     r2, r5
  FFF66A6C  2023              beq.b   loc_FFF66A8F  ; XREF OUT: 0xFFF66A8F:loc_FFF66A8F
  FFF66A6E  5FFF              movu.w  r15, r15
  FFF66A70  EFF5              mov.l   r15, r5
  FFF66A72  7615A400          mul     #0A4h, r5
  FFF66A76  FEC534            movu.b  [r5, r3], r4
  FFF66A79  4714              cmp     r1, r4
  FFF66A7B  2114              bne.b   loc_FFF66A8F  ; XREF OUT: 0xFFF66A8F:loc_FFF66A8F
  FFF66A7D  621F              add     #1, r15
  FFF66A7F  5FFF              movu.w  r15, r15
  FFF66A81  EFF5              mov.l   r15, r5
  FFF66A83  760F2303          cmp     #323h, r15
  FFF66A87  21E3              bne.b   loc_FFF66A6A  ; XREF OUT: 0xFFF66A6A:loc_FFF66A6A
  FFF66A89  660F              mov.l   #0, r15
  FFF66A8B  EFF5              mov.l   r15, r5
  FFF66A8D  2EDD              bra.b   loc_FFF66A6A  ; XREF OUT: 0xFFF66A6A:loc_FFF66A6A
loc_FFF66A8F:
  ; XREF IN: 0xFFF66A6C(Code_Near_Jump), 0xFFF66A7B(Code_Near_Jump)
  FFF66A8F  D36F              mov.w   r15, [r6]
  FFF66A91  3F6601            rtsd    #4, r6-r6
