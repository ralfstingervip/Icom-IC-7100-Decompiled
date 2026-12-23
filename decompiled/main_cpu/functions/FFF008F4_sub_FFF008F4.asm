; ============================================================================
; Function: sub_FFF008F4
; Address:  0xFFF008F4 - 0xFFF0093C (size=72 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF00974 (sub_FFF0093C) [Code_Near_Call]
;   <- 0xFFF014E7 (sub_FFF014CA) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF008E1 (sub_FFF008E1) [Code_Near_Jump]
; ============================================================================

sub_FFF008F4:
  ; XREF IN: 0xFFF00974(Code_Near_Call), 0xFFF014E7(Code_Near_Jump)
  FFF008F4  5B11              movu.b  r1, r1
  FFF008F6  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF008FC  6614              mov.l   #1, r4
  FFF008FE  FE0154            mov.b   r4, [r1, r5]
  FFF00901  FB526A17F0FF      mov.l   #unk_FFF0176A, r5  ; XREF OUT: 0xFFF0176A:unk_FFF0176A
  FFF00907  5854              movu.b  [r5], r4
  FFF00909  4741              cmp     r4, r1
  FFF0090B  2B11              ble.b   loc_FFF0091C  ; XREF OUT: 0xFFF0091C:loc_FFF0091C
  FFF0090D  FF0241            sub     r4, r1, r2
  FFF00910  6012              sub     #1, r2
  FFF00912  FB12A8340100      mov.l   #byte_134A8, r1  ; XREF OUT: 0x000134A8:byte_134A8
  FFF00918  5B22              movu.b  r2, r2
  FFF0091A  2EC7              bra.b   sub_FFF008E1  ; XREF OUT: 0xFFF008E1:sub_FFF008E1
loc_FFF0091C:
  ; XREF IN: 0xFFF0090B(Code_Near_Jump)
  FFF0091C  7114FF            add     #-1, r1, r4
  FFF0091F  FB22BC350100      mov.l   #byte_135BC, r2  ; XREF OUT: 0x000135BC:byte_135BC
  FFF00925  FD8345            shlr    #3, r4, r5
  FFF00928  4B52              add     r5, r2
  FFF0092A  FB127017F0FF      mov.l   #unk_FFF01770, r1  ; XREF OUT: 0xFFF01770:unk_FFF01770
  FFF00930  6474              and     #7, r4
  FFF00932  5823              movu.b  [r2], r3
  FFF00934  FEC415            movu.b  [r4, r1], r5
  FFF00937  5753              or      r5, r3
  FFF00939  C323              mov.b   r3, [r2]
  FFF0093B  02                rts
