; ============================================================================
; Function: sub_FFF2884A
; Address:  0xFFF2884A - 0xFFF28862 (size=24 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF28920 (sub_FFF288CC) [Code_Near_Call]
;   <- 0xFFF2892C (sub_FFF288CC) [Code_Near_Call]
;   <- 0xFFF28938 (sub_FFF288CC) [Code_Near_Call]
;   <- 0xFFF28944 (sub_FFF288CC) [Code_Near_Call]
;   <- 0xFFF28A4E (sub_FFF288CC) [Code_Near_Call]
; ============================================================================

sub_FFF2884A:
  ; XREF IN: 0xFFF28920(Code_Near_Call), 0xFFF2892C(Code_Near_Call), 0xFFF28938(Code_Near_Call), 0xFFF28944(Code_Near_Call), 0xFFF28A4E(Code_Near_Call)
  FFF2884A  6644              mov.l   #4, r4
loc_FFF2884C:
  ; XREF IN: 0xFFF2885F(Code_Near_Jump)
  FFF2884C  5825              movu.b  [r2], r5
  FFF2884E  755580            cmp     #-80h, r5
  FFF28851  2906              blt.b   loc_FFF28857  ; XREF OUT: 0xFFF28857:loc_FFF28857
  FFF28853  F81400            mov.b   #0, [r1]
  FFF28856  0B                bra.s   loc_FFF28859  ; XREF OUT: 0xFFF28859:loc_FFF28859
loc_FFF28857:
  ; XREF IN: 0xFFF28851(Code_Near_Jump)
  FFF28857  C315              mov.b   r5, [r1]
loc_FFF28859:
  ; XREF IN: 0xFFF28856(Code_Near_Jump)
  FFF28859  6211              add     #1, r1
  FFF2885B  6212              add     #1, r2
  FFF2885D  6014              sub     #1, r4
  FFF2885F  21ED              bne.b   loc_FFF2884C  ; XREF OUT: 0xFFF2884C:loc_FFF2884C
  FFF28861  02                rts
