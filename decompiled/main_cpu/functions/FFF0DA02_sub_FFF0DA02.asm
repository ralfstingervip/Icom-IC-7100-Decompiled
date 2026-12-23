; ============================================================================
; Function: sub_FFF0DA02
; Address:  0xFFF0DA02 - 0xFFF0DA4A (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0DDF8 (sub_FFF0C94B) [Code_Near_Call]
; ============================================================================

sub_FFF0DA02:
  ; XREF IN: 0xFFF0DDF8(Code_Near_Call)
  FFF0DA02  FD8614            shlr    #6, r1, r4
  FFF0DA05  FD8315            shlr    #3, r1, r5
  FFF0DA08  6414              and     #1, r4
  FFF0DA0A  6415              and     #1, r5
  FFF0DA0C  6C24              shll    #2, r4
  FFF0DA0E  6C15              shll    #1, r5
  FFF0DA10  4B54              add     r5, r4
  FFF0DA12  EF15              mov.l   r1, r5
  FFF0DA14  6415              and     #1, r5
  FFF0DA16  4B54              add     r5, r4
  FFF0DA18  FD9215            shlr    #12h, r1, r5
  FFF0DA1B  75251F            and     #1Fh, r5
  FFF0DA1E  E325              mov.l   r5, [r2]
  FFF0DA20  6602              mov.l   #0, r2
  FFF0DA22  EF23              mov.l   r2, r3
loc_FFF0DA24:
  ; XREF IN: 0xFFF0DA2D(Code_Near_Jump), 0xFFF0DA31(Code_Near_Jump), 0xFFF0DA35(Code_Near_Jump), 0xFFF0DA40(Code_Near_Jump)
  FFF0DA24  6213              add     #1, r3
  FFF0DA26  75531E            cmp     #1Eh, r3
  FFF0DA29  2A19              bgt.b   loc_FFF0DA42  ; XREF OUT: 0xFFF0DA42:loc_FFF0DA42
  FFF0DA2B  6163              cmp     #6, r3
  FFF0DA2D  20F7              beq.b   loc_FFF0DA24  ; XREF OUT: 0xFFF0DA24:loc_FFF0DA24
  FFF0DA2F  6133              cmp     #3, r3
  FFF0DA31  20F3              beq.b   loc_FFF0DA24  ; XREF OUT: 0xFFF0DA24:loc_FFF0DA24
  FFF0DA33  6103              cmp     #0, r3
  FFF0DA35  20EF              beq.b   loc_FFF0DA24  ; XREF OUT: 0xFFF0DA24:loc_FFF0DA24
  FFF0DA37  EF15              mov.l   r1, r5
  FFF0DA39  FD6035            shlr    r3, r5
  FFF0DA3C  6415              and     #1, r5
  FFF0DA3E  4B52              add     r5, r2
  FFF0DA40  2EE4              bra.b   loc_FFF0DA24  ; XREF OUT: 0xFFF0DA24:loc_FFF0DA24
loc_FFF0DA42:
  ; XREF IN: 0xFFF0DA29(Code_Near_Jump)
  FFF0DA42  6472              and     #7, r2
  FFF0DA44  4742              cmp     r4, r2
  FFF0DA46  FCDB10            sceq.l  r1
  FFF0DA49  02                rts
