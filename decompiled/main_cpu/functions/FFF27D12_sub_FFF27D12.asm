; ============================================================================
; Function: sub_FFF27D12
; Address:  0xFFF27D12 - 0xFFF27D6B (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF27E0D (sub_FFF27D6B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; ============================================================================

sub_FFF27D12:
  ; XREF IN: 0xFFF27E0D(Code_Near_Call)
  FFF27D12  6E68              pushm   r6-r8
  FFF27D14  6040              sub     #4, sp
  FFF27D16  FB527C86F8FF      mov.l   #unk_FFF8867C, r5  ; XREF OUT: 0xFFF8867C:unk_FFF8867C
  FFF27D1C  5B22              movu.b  r2, r2
  FFF27D1E  EF48              mov.l   r4, r8
  FFF27D20  FED254            movu.w  [r2, r5], r4
  FFF27D23  EF37              mov.l   r3, r7
  FFF27D25  FDA345            shar    #3, r4, r5
  FFF27D28  6475              and     #7, r5
  FFF27D2A  FDA643            shar    #6, r4, r3
  FFF27D2D  6C45              shll    #4, r5
  FFF27D2F  6474              and     #7, r4
  FFF27D31  4B45              add     r4, r5
  FFF27D33  EF16              mov.l   r1, r6
  FFF27D35  C303              mov.b   r3, 4+var_4[sp]
  FFF27D37  800D              mov.b   r5, 4+var_3[sp]
  FFF27D39  6040              sub     #4, sp
  FFF27D3B  F80506            mov.w   #6, 8+var_8[sp]
  FFF27D3E  710104            add     #8+var_4, sp, r1
  FFF27D41  6634              mov.l   #3, r4
  FFF27D43  6603              mov.l   #0, r3
  FFF27D45  EF62              mov.l   r6, r2
  FFF27D47  3937D3            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF27D4A  6240              add     #4, sp
  FFF27D4C  75454E            mov.l   #4Eh, r5 ; 'N'
  FFF27D4F  5B77              movu.b  r7, r7
  FFF27D51  EF54              mov.l   r5, r4
  FFF27D53  6107              cmp     #0, r7
  FFF27D55  14                beq.s   loc_FFF27D59  ; XREF OUT: 0xFFF27D59:loc_FFF27D59
  FFF27D56  754552            mov.l   #52h, r5 ; 'R'
loc_FFF27D59:
  ; XREF IN: 0xFFF27D55(Code_Near_Jump)
  FFF27D59  5B88              movu.b  r8, r8
  FFF27D5B  6108              cmp     #0, r8
  FFF27D5D  14                beq.s   loc_FFF27D61  ; XREF OUT: 0xFFF27D61:loc_FFF27D61
  FFF27D5E  754452            mov.l   #52h, r4 ; 'R'
loc_FFF27D61:
  ; XREF IN: 0xFFF27D5D(Code_Near_Jump)
  FFF27D61  3C632D            mov.b   #2Dh, 3[r6] ; '-'
  FFF27D64  8165              mov.b   r5, 4[r6]
  FFF27D66  816C              mov.b   r4, 5[r6]
  FFF27D68  3F6804            rtsd    #10h, r6-r8
