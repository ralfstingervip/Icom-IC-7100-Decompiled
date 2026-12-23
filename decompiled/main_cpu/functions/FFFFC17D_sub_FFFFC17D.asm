; ============================================================================
; Function: sub_FFFFC17D
; Address:  0xFFFFC17D - 0xFFFFC18B (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0xFFFFC50C (sub_FFFFC3CB) [Code_Near_Call]
;   <- 0xFFFFC51F (sub_FFFFC3CB) [Code_Near_Call]
; ============================================================================

sub_FFFFC17D:
  ; XREF IN: 0xFFFFC50C(Code_Near_Call), 0xFFFFC51F(Code_Near_Call)
  FFFFC17D  09                bra.s   loc_FFFFC186  ; XREF OUT: 0xFFFFC186:loc_FFFFC186
loc_FFFFC17E:
  ; XREF IN: 0xFFFFC188(Code_Near_Jump)
  FFFFC17E  FD3825            movu.b  [r2+], r5
  FFFFC181  6013              sub     #1, r3
  FFFFC183  FD2015            mov.b   r5, [r1+]
loc_FFFFC186:
  ; XREF IN: 0xFFFFC17D(Code_Near_Jump)
  FFFFC186  6103              cmp     #0, r3
  FFFFC188  21F6              bne.b   loc_FFFFC17E  ; XREF OUT: 0xFFFFC17E:loc_FFFFC17E
  FFFFC18A  02                rts
