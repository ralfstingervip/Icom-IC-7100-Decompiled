; ============================================================================
; Function: sub_FFF585BA
; Address:  0xFFF585BA - 0xFFF585DE (size=56 bytes, chunks=2)
; Callees (2):
;   -> 0xFFF57C99 (sub_FFF57C99) [Code_Near_Call]
;   -> 0xFFF57CB4 (sub_FFF584E1) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF585BA..0xFFF585DE ---
sub_FFF585BA:
  FFF585BA  6E6A              pushm   r6-r10
  FFF585BC  EF3A              mov.l   r3, r10
  FFF585BE  EF28              mov.l   r2, r8
  FFF585C0  EF17              mov.l   r1, r7
  FFF585C2  EF49              mov.l   r4, r9
  FFF585C4  39D5F6            bsr.w   sub_FFF57C99  ; XREF OUT: 0xFFF57C99:sub_FFF57C99
  FFF585C7  EF16              mov.l   r1, r6
  FFF585C9  C317              mov.b   r7, [r1]
  FFF585CB  6241              add     #4, r1
  FFF585CD  6683              mov.l   #8, r3
  FFF585CF  EF82              mov.l   r8, r2
  FFF585D1  7F8F              smovf
  FFF585D3  E76A03            mov.l   r10, 0Ch[r6]
  FFF585D6  C76910            mov.b   r9, 10h[r6]
  FFF585D9  6F6A              popm    r6-r10
  FFF585DB  38D9F6            bra.w   loc_FFF57CB4  ; XREF OUT: 0xFFF57CB4:loc_FFF57CB4
; --- Chunk 0xFFF57CB4..0xFFF57CC8 ---
loc_FFF57CB4:
  ; XREF IN: 0xFFF582C8(Code_Near_Jump), 0xFFF58325(Code_Near_Jump), 0xFFF5837E(Code_Near_Jump), 0xFFF58427(Code_Near_Jump), 0xFFF584DE(Code_Near_Jump), 0xFFF58508(Code_Near_Jump), 0xFFF58556(Code_Near_Jump), 0xFFF58571(Code_Near_Jump), ... (+2)
  FFF57CB4  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CBA  5851              movu.b  [r5], r1
  FFF57CBC  39D2FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CBF  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CC5  C351              mov.b   r1, [r5]
  FFF57CC7  02                rts
