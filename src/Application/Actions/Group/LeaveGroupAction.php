<?php

declare(strict_types=1);

namespace App\Application\Actions\Group;

use Psr\Http\Message\ResponseInterface as Response;
use Slim\Exception\HttpForbiddenException;

class LeaveGroupAction extends GroupAction
{
    protected function action(): Response
    {
        // Get the group ID from the URL.
        $groupId = (int) $this->resolveArg('id');

        // Get the authenticated user.
        $authUser = $this->request->getAttribute('authUser');

        $userId = (int) $authUser['id'];

        // Attempt to leave the group.
        $leaved = $this->groupRepository->leaveGroup(
            $userId,
            $groupId
        );

        if (!$leaved) {
            throw new HttpForbiddenException(
                $this->request,
                'You must be member of the group, before you can leave.'
            );
        }

        return $this->respondWithData([
            'message' => 'Successfully left the group.',
            'group_id' => $groupId
        ], 200);
    }
}
