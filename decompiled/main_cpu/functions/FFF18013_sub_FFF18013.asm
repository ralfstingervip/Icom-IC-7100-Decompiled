; ============================================================================
; Function: sub_FFF18013
; Address:  0xFFF18013 - 0xFFF18043 (size=48 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF17E88 (sub_FFF17E1C) [Code_Near_Call]
;   <- 0xFFF17FD3 (sub_FFF17DE2) [Code_Near_Call]
; ============================================================================

sub_FFF18013:
  ; XREF IN: 0xFFF17E88(Code_Near_Call), 0xFFF17FD3(Code_Near_Call)
  FFF18013  5B11              movu.b  r1, r1
  FFF18015  EF15              mov.l   r1, r5
  FFF18017  755161            cmp     #61h, r1 ; 'a'
  FFF1801A  290C              blt.b   loc_FFF18026  ; XREF OUT: 0xFFF18026:loc_FFF18026
  FFF1801C  75557A            cmp     #7Ah, r5 ; 'z'
  FFF1801F  2A07              bgt.b   loc_FFF18026  ; XREF OUT: 0xFFF18026:loc_FFF18026
  FFF18021  7115E0            add     #-20h, r1, r5
  FFF18024  5B55              movu.b  r5, r5
loc_FFF18026:
  ; XREF IN: 0xFFF1801A(Code_Near_Jump), 0xFFF1801F(Code_Near_Jump)
  FFF18026  FB127CADF9FF      mov.l   #unk_FFF9AD7C, r1  ; XREF OUT: 0xFFF9AD7C:unk_FFF9AD7C
loc_FFF1802C:
  ; XREF IN: 0xFFF18032(Code_Near_Jump), 0xFFF1803E(Code_Near_Jump)
  FFF1802C  FD3814            movu.b  [r1+], r4
  FFF1802F  755420            cmp     #20h, r4 ; ' '
  FFF18032  29FA              blt.b   loc_FFF1802C  ; XREF OUT: 0xFFF1802C:loc_FFF1802C
  FFF18034  4754              cmp     r5, r4
  FFF18036  200C              beq.b   loc_FFF18042  ; XREF OUT: 0xFFF18042:loc_FFF18042
  FFF18038  7554FF            cmp     #-1, r4
  FFF1803B  15                beq.s   loc_FFF18040  ; XREF OUT: 0xFFF18040:loc_FFF18040
  FFF1803C  6211              add     #1, r1
  FFF1803E  2EEE              bra.b   loc_FFF1802C  ; XREF OUT: 0xFFF1802C:loc_FFF1802C
loc_FFF18040:
  ; XREF IN: 0xFFF1803B(Code_Near_Jump)
  FFF18040  6601              mov.l   #0, r1
loc_FFF18042:
  ; XREF IN: 0xFFF18036(Code_Near_Jump)
  FFF18042  02                rts
