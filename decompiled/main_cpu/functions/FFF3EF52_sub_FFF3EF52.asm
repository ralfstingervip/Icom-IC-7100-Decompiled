; ============================================================================
; Function: sub_FFF3EF52
; Address:  0xFFF3EF52 - 0xFFF3EF7E (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF20A5F (sub_FFF20A0A) [Code_Near_Call]
;   <- 0xFFF23B52 (sub_FFF23B50) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4C9E2 (sub_FFF4C9E2) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
; ============================================================================

sub_FFF3EF52:
  ; XREF IN: 0xFFF20A5F(Code_Near_Call), 0xFFF23B52(Code_Near_Call)
  FFF3EF52  7EA6              push.l  r6
  FFF3EF54  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3EF5A  6606              mov.l   #0, r6
  FFF3EF5C  F457              btst    #7, [r5].b
  FFF3EF5E  2119              bne.b   loc_FFF3EF77  ; XREF OUT: 0xFFF3EF77:loc_FFF3EF77
  FFF3EF60  F456              btst    #6, [r5].b
  FFF3EF62  2115              bne.b   loc_FFF3EF77  ; XREF OUT: 0xFFF3EF77:loc_FFF3EF77
  FFF3EF64  057EDA00          bsr.a   sub_FFF4C9E2  ; XREF OUT: 0xFFF4C9E2:sub_FFF4C9E2
  FFF3EF68  6101              cmp     #0, r1
  FFF3EF6A  200F              beq.b   loc_FFF3EF79  ; XREF OUT: 0xFFF3EF79:loc_FFF3EF79
  FFF3EF6C  6603              mov.l   #0, r3
  FFF3EF6E  6612              mov.l   #1, r2
  FFF3EF70  754146            mov.l   #46h, r1 ; 'F'
  FFF3EF73  053B20FD          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF3EF77:
  ; XREF IN: 0xFFF3EF5E(Code_Near_Jump), 0xFFF3EF62(Code_Near_Jump)
  FFF3EF77  6616              mov.l   #1, r6
loc_FFF3EF79:
  ; XREF IN: 0xFFF3EF6A(Code_Near_Jump)
  FFF3EF79  EF61              mov.l   r6, r1
  FFF3EF7B  3F6601            rtsd    #4, r6-r6
