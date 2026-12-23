; ============================================================================
; Function: sub_FFF1104E
; Address:  0xFFF1104E - 0xFFF11097 (size=73 bytes, chunks=1)
; Callers (33):
;   <- 0xFFF090EC (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF0910F (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF093D4 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09428 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0946C (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09486 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF094D0 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF094EE (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0953E (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09555 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF095E9 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09959 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0A1E0 (sub_FFF0A0F0) [Code_Near_Call]
;   <- 0xFFF0BCF8 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0BD1F (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0BD4A (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0D3D0 (sub_FFF0D3B1) [Code_Near_Call]
;   <- 0xFFF0E3DB (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF110E2 (sub_FFF11097) [Code_Near_Jump]
;   <- 0xFFF11101 (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF111E5 (sub_FFF111E5) [Code_Near_Jump]
;   <- 0xFFF11F9E (sub_FFF11F21) [Code_Near_Call]
;   <- 0xFFF21B04 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF37315 (sub_FFF372A8) [Code_Near_Call]
;   <- 0xFFF3C322 (sub_FFF3C31E) [Code_Near_Call]
;   <- 0xFFF3C540 (sub_FFF3C536) [Code_Near_Call]
;   <- 0xFFF3C557 (sub_FFF3C536) [Code_Near_Call]
;   <- 0xFFF3C57A (sub_FFF3C566) [Code_Near_Call]
;   <- 0xFFF3C599 (sub_FFF3C582) [Code_Near_Call]
;   <- 0xFFF4B6D2 (sub_FFF4B6C2) [Code_Near_Jump]
;   <- 0xFFF5325B (sub_FFF53238) [Code_Near_Call]
;   <- 0xFFF6A6BD (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A6D5 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF11039 (sub_FFF11039) [Code_Near_Call]
; ============================================================================

sub_FFF1104E:
  ; XREF IN: 0xFFF090EC(Code_Near_Call), 0xFFF0910F(Code_Near_Call), 0xFFF093D4(Code_Near_Call), 0xFFF09428(Code_Near_Call), 0xFFF0946C(Code_Near_Call), 0xFFF09486(Code_Near_Call), 0xFFF094D0(Code_Near_Call), 0xFFF094EE(Code_Near_Call), ... (+25)
  FFF1104E  6040              sub     #4, sp
  FFF11050  FB3210040000      mov.l   #byte_410, r3  ; XREF OUT: 0x00000410:byte_410
  FFF11056  5835              movu.b  [r3], r5
  FFF11058  F80401            mov.b   #1, 4+var_4[sp]
  FFF1105B  6105              cmp     #0, r5
  FFF1105D  2036              beq.b   loc_FFF11093  ; XREF OUT: 0xFFF11093:loc_FFF11093
  FFF1105F  FB5210040000      mov.l   #byte_410, r5  ; XREF OUT: 0x00000410:byte_410
  FFF11065  F15705            bset    #7, 5[r5].b
  FFF11068  6624              mov.l   #2, r4
  FFF1106A  F55505            btst    #5, 5[r5].b
  FFF1106D  200D              beq.b   loc_FFF1107A  ; XREF OUT: 0xFFF1107A:loc_FFF1107A
  FFF1106F  A8B5              mov.l   8[r3], r5
  FFF11071  6105              cmp     #0, r5
  FFF11073  2012              beq.b   loc_FFF11085  ; XREF OUT: 0xFFF11085:loc_FFF11085
  FFF11075  EF01              mov.l   sp, r1
  FFF11077  7F15              jsr     r5
  FFF11079  0A                bra.s   loc_FFF11083  ; XREF OUT: 0xFFF11083:loc_FFF11083
loc_FFF1107A:
  ; XREF IN: 0xFFF1106D(Code_Near_Jump)
  FFF1107A  A8BD              mov.l   0Ch[r3], r5
  FFF1107C  6105              cmp     #0, r5
  FFF1107E  17                beq.s   loc_FFF11085  ; XREF OUT: 0xFFF11085:loc_FFF11085
  FFF1107F  EF01              mov.l   sp, r1
  FFF11081  7F15              jsr     r5
loc_FFF11083:
  ; XREF IN: 0xFFF11079(Code_Near_Jump)
  FFF11083  EF14              mov.l   r1, r4
loc_FFF11085:
  ; XREF IN: 0xFFF11073(Code_Near_Jump), 0xFFF1107E(Code_Near_Jump)
  FFF11085  6134              cmp     #3, r4
  FFF11087  14                beq.s   loc_FFF1108B  ; XREF OUT: 0xFFF1108B:loc_FFF1108B
  FFF11088  39B1FF            bsr.w   sub_FFF11039  ; XREF OUT: 0xFFF11039:sub_FFF11039
loc_FFF1108B:
  ; XREF IN: 0xFFF11087(Code_Near_Jump)
  FFF1108B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF11091  F054              bset    #4, [r5].b
loc_FFF11093:
  ; XREF IN: 0xFFF1105D(Code_Near_Jump)
  FFF11093  5801              movu.b  4+var_4[sp], r1
  FFF11095  6701              rtsd    #1
