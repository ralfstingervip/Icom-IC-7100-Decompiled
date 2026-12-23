; ============================================================================
; Function: sub_FFF6B365
; Address:  0xFFF6B365 - 0xFFF6B387 (size=34 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF6AA1F (sub_FFF6AA19) [Code_Near_Call]
;   <- 0xFFF6AA50 (sub_FFF6AA4A) [Code_Near_Call]
;   <- 0xFFF6AAAD (sub_FFF6AA7B) [Code_Near_Call]
;   <- 0xFFF6AAF0 (sub_FFF6AABE) [Code_Near_Call]
;   <- 0xFFF6ABD6 (sub_FFF6ABA6) [Code_Near_Call]
;   <- 0xFFF6AC01 (sub_FFF6ABEB) [Code_Near_Call]
;   <- 0xFFF6ACE0 (sub_FFF6ACDE) [Code_Near_Call]
;   <- 0xFFF6AD21 (sub_FFF6AD1F) [Code_Near_Call]
;   <- 0xFFF6AD7C (sub_FFF6AD60) [Code_Near_Call]
;   <- 0xFFF6ADCC (sub_FFF6ADB0) [Code_Near_Call]
;   <- 0xFFF6B043 (sub_FFF6B01A) [Code_Near_Call]
;   <- 0xFFF6B071 (sub_FFF6B062) [Code_Near_Call]
; ============================================================================

sub_FFF6B365:
  ; XREF IN: 0xFFF6AA1F(Code_Near_Call), 0xFFF6AA50(Code_Near_Call), 0xFFF6AAAD(Code_Near_Call), 0xFFF6AAF0(Code_Near_Call), 0xFFF6ABD6(Code_Near_Call), 0xFFF6AC01(Code_Near_Call), 0xFFF6ACE0(Code_Near_Call), 0xFFF6AD21(Code_Near_Call), ... (+4)
  FFF6B365  5F11              movu.w  r1, r1
  FFF6B367  6605              mov.l   #0, r5
  FFF6B369  6161              cmp     #6, r1
  FFF6B36B  2017              beq.b   loc_FFF6B382  ; XREF OUT: 0xFFF6B382:loc_FFF6B382
  FFF6B36D  6151              cmp     #5, r1
  FFF6B36F  2013              beq.b   loc_FFF6B382  ; XREF OUT: 0xFFF6B382:loc_FFF6B382
  FFF6B371  6131              cmp     #3, r1
  FFF6B373  11                beq.s   loc_FFF6B37C  ; XREF OUT: 0xFFF6B37C:loc_FFF6B37C
  FFF6B374  6141              cmp     #4, r1
  FFF6B376  11                beq.s   loc_FFF6B37F  ; XREF OUT: 0xFFF6B37F:loc_FFF6B37F
  FFF6B377  755113            cmp     #13h, r1
  FFF6B37A  10                beq.s   loc_FFF6B382  ; XREF OUT: 0xFFF6B382:loc_FFF6B382
  FFF6B37B  09                bra.s   loc_FFF6B384  ; XREF OUT: 0xFFF6B384:loc_FFF6B384
loc_FFF6B37C:
  ; XREF IN: 0xFFF6B373(Code_Near_Jump)
  FFF6B37C  66D5              mov.l   #0Dh, r5
  FFF6B37E  0E                bra.s   loc_FFF6B384  ; XREF OUT: 0xFFF6B384:loc_FFF6B384
loc_FFF6B37F:
  ; XREF IN: 0xFFF6B376(Code_Near_Jump)
  FFF6B37F  66C5              mov.l   #0Ch, r5
  FFF6B381  0B                bra.s   loc_FFF6B384  ; XREF OUT: 0xFFF6B384:loc_FFF6B384
loc_FFF6B382:
  ; XREF IN: 0xFFF6B36B(Code_Near_Jump), 0xFFF6B36F(Code_Near_Jump), 0xFFF6B37A(Code_Near_Jump)
  FFF6B382  66E5              mov.l   #0Eh, r5
loc_FFF6B384:
  ; XREF IN: 0xFFF6B37B(Code_Near_Jump), 0xFFF6B37E(Code_Near_Jump), 0xFFF6B381(Code_Near_Jump)
  FFF6B384  EF51              mov.l   r5, r1
  FFF6B386  02                rts
