import { Component, inject, ChangeDetectionStrategy, OnDestroy } from '@angular/core';
import { ReactiveFormsModule, FormGroup, FormControl } from '@angular/forms';
import { ServiceMessages } from '../service-messages';
import { ActivatedRoute } from '@angular/router';
import { AsyncPipe } from '@angular/common';


@Component({
    selector: 'app-chats-room-chat',
    templateUrl: './chats-room-chat.html',
    styleUrl: './chats-room-chat.css',
    changeDetection: ChangeDetectionStrategy.Eager,
    imports: [ ReactiveFormsModule, AsyncPipe ],
    providers: [ ServiceMessages ],
})
export class ChatsRoomChat implements OnDestroy
{
    constructor()
    {
        this.activatedRoute.params.subscribe((params) =>
        {
            this.messages.disconnect();

            const chatId = params['chatId'];
            if (typeof chatId === 'string' && chatId)
            {
                this.messages.connect(chatId);
            }
        });
    }


    private readonly activatedRoute = inject(ActivatedRoute);
    public readonly messages = inject(ServiceMessages);

    public form = new FormGroup({
        text: new FormControl('', []),
    });


    ngOnDestroy()
    {
        this.messages.disconnect();
    }


    public onMessageSubmit()
    {
        const m = this.form.value.text?.trim();
        if (!m)
        {
            // undefined or empty message
            return;
        }

        this.messages.send(m).subscribe();
        this.form.controls.text.reset();
    }
}
